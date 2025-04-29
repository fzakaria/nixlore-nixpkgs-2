From: "rasmus-kirk" <rasmus-kirk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No way to customize manim's LaTeX package
Date: Tue, 29 Apr 2025 11:41:20 +0000
Message-ID: <249566.c2838494591@nixpkgs.nixlore.dev>
In-Reply-To: <249566@nixpkgs.nixlore.dev>
References: <249566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249566#issuecomment-2838494591
X-GitHub-Login: rasmus-kirk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tobiasBora @xworld21 

Neither of these seem to work for me using the following flake:

```nix
{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs }:
    let
      # Systems supported
      allSystems = [
        "x86_64-linux" # 64-bit Intel/AMD Linux
        "aarch64-linux" # 64-bit ARM Linux
        "x86_64-darwin" # 64-bit Intel macOS
        "aarch64-darwin" # 64-bit ARM macOS
      ];

      # Helper to provide system-specific attributes
      forAllSystems = f: nixpkgs.lib.genAttrs allSystems (system: f {
        pkgs = import nixpkgs {
          inherit system;
        };
      });
    in
    {
      devShells = forAllSystems ({ pkgs } : {
        default = pkgs.mkShell {
          packages = with pkgs; [
            (manim.overrideAttrs { texliveInfraOnly = texliveInfraOnly.withPackages (ps: [ ps.mathtools ]); })
            # (manim.overrideAttrs { texliveInfraOnly = texlive.combined.scheme-full; })
            ruff
            pyright
            (pkgs.python3.withPackages (p: with p; [
              pyright
            ]))
          ];
        };
      });
    };
}
```
