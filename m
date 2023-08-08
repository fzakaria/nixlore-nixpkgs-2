From: "tboerger" <tboerger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] molecule: init at 5.1.0, python310Packages.molecule-plugins: init at 23.4.1
Date: Tue, 08 Aug 2023 11:12:00 +0000
Message-ID: <241313.c1669414371@nixpkgs.nixlore.dev>
In-Reply-To: <241313@nixpkgs.nixlore.dev>
References: <241313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241313#issuecomment-1669414371
X-GitHub-Login: tboerger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With aflake like the following I'm finally able to use molecule installed via Nix. So generally the packages seem to work as expected.

```
{
  description = "Nix flake for development";

  inputs = {
    nixpkgs = {
      url = "github:nixos/nixpkgs/nixpkgs-unstable";
    };

    moleculepkgs = {
      url = "github:dawidd6/nixpkgs/molecule";
    };

    utils = {
      url = "github:numtide/flake-utils";
    };
  };

  outputs = { self, nixpkgs, moleculepkgs, utils, ... }@inputs:
    utils.lib.eachDefaultSystem (system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
        molecule-plugins = moleculepkgs.legacyPackages.${system}.python3Packages.molecule-plugins;
        molecule = moleculepkgs.legacyPackages.${system}.molecule;

      in
      {
        devShell = pkgs.mkShell {
          buildInputs = with pkgs; [
            ansible
            ansible-doctor
            ansible-lint
            ansible-later

            molecule
            molecule-plugins
          ];
        };
      }
    );
}
```
