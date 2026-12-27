# frozen_string_literal: true

RSpec.describe Glyphs do
  describe "the gemspec's phlex requirement" do
    let(:requirement) do
      spec = Gem::Specification.load(File.expand_path("../glyphs.gemspec", __dir__))
      spec.runtime_dependencies.find { |dependency| dependency.name == "phlex" }.requirement
    end

    it "takes Phlex 2 and Phlex 3, and no later major" do
      versions = %w[2.0.0 2.4.4 3.0.0 3.1.0 4.0.0]

      expect(versions.select { |version| requirement.satisfied_by?(Gem::Version.new(version)) })
        .to eq(%w[2.0.0 2.4.4 3.0.0 3.1.0])
    end
  end
end
