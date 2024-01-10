From: "pjones" <pjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ruby: documentation is missing
Date: Wed, 10 Jan 2024 22:50:23 +0000
Message-ID: <154283.c1885870530@nixpkgs.nixlore.dev>
In-Reply-To: <154283@nixpkgs.nixlore.dev>
References: <154283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154283#issuecomment-1885870530
X-GitHub-Login: pjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's surprisingly difficult to get a development environment where Ruby docs *and* installed gem docs are available.  Here is a flake that I'm currently using:

```nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
  };

  outputs = { self, nixpkgs }:
    let
      supportedSystems = [
        "x86_64-linux"
      ];

      # Function to generate a set based on supported systems:
      forAllSystems = f:
        nixpkgs.lib.genAttrs supportedSystems (system: f system);

      # Attribute set of nixpkgs for each system:
      nixpkgsFor = forAllSystems (system:
        import nixpkgs { inherit system; });

      # Which version of Ruby are we using?
      ruby = pkgs: pkgs.ruby_3_3;

      # Function to force installation of documentation for the given
      # Ruby Gem:
      withDocs = map (gem: gem.override {
        document = [ "ri" ];
      });

      rubyWithPackages = pkgs:
        (ruby pkgs).withPackages (ps:
          with ps;
          withDocs [
            rubocop
            minitest
          ]);
    in
    {
      devShells = forAllSystems (system:
        let pkgs = nixpkgsFor.${system}; in
        {
          default = pkgs.mkShell {
            buildInputs = with pkgs; [
              (rubyWithPackages pkgs)
              (ruby pkgs).devdoc
            ];
          };
        });
    };
}
```

@marsam Do you have any suggestions on how to improve this?  Is there a better way to get Ruby docs into the current environment?
