From: "fstaffa" <fstaffa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to use old versions of terraform
Date: Sun, 05 Mar 2023 13:27:40 +0000
Message-ID: <218617.c1455092177@nixpkgs.nixlore.dev>
In-Reply-To: <218617@nixpkgs.nixlore.dev>
References: <218617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218617#issuecomment-1455092177
X-GitHub-Login: fstaffa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With flakes you can make it even easier - you can use the specific nixpkgs commit as a flake input (and don't have to specify hash as with fetchTarball)

```
{
  description = "A flake for terraform pinned to specific version";

  inputs = {
    nixpkgs.url = "nixpkgs"; # Resolves to github:NixOS/nixpkgs
    # Helpers for system-specific outputs
    flake-utils.url = "github:numtide/flake-utils";
    # Fetched via https://lazamar.co.uk/nix-versions/?channel=nixpkgs-unstable&package=terraform
    terraform_1_0_8-nixpkgs.url = "github:NixOS/nixpkgs/2cdd608fab0af07647da29634627a42852a8c97f";
  };

  outputs = { self, nixpkgs, flake-utils, terraform_1_0_8-nixpkgs }:
    flake-utils.lib.eachDefaultSystem (system:
      let pkgs = nixpkgs.legacyPackages.${system};
      in
        {
          devShell = pkgs.mkShell { buildInputs = [ terraform_1_0_8-nixpkgs.legacyPackages.${system}.terraform pkgs.tflint pkgs.terraform-docs ]; };
        });
}
```
