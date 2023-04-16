From: "mrtolkien" <mrtolkien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: rtx (asdf rust clone)
Date: Sun, 16 Apr 2023 11:20:23 +0000
Message-ID: <226450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226450
X-GitHub-Login: mrtolkien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Polyglot runtime manager (asdf rust clone)

**Metadata**

* homepage URL: https://github.com/jdxcode/rtx#readme
* source URL: https://github.com/jdxcode/rtx
* license: MIT
* platforms: linux + mac

**Notes**

I've just started using `nix-env` so I'm very much unsure as to how to package this but [instructions are given here](https://github.com/jdxcode/rtx#nix):
```nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    flake-utils.url = "github:numtide/flake-utils";
    rtx-flake = {
      url = "github:chadac/rtx/add-nix-flake";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.flake-utils.follows = "flake-utils";
    };
  };

  outputs = { self, nixpkgs, flake-utils, rtx-flake }:
    flake-utils.lib.eachDefaultSystem(system:
      let
        pkgs = import nixpkgs {
          inherit system;
          overlays = [ rtx-flake.overlay ];
        };
      in {
        devShells.default = pkgs.mkShell {
          name = "my-dev-env";
          nativeBuildInputs = with pkgs; [
            rtx
          ];
        };
      }
    );
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/226450
