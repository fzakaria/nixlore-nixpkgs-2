From: "x418" <x418@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to use old versions of terraform
Date: Wed, 01 Mar 2023 18:05:17 +0000
Message-ID: <218617.c1450622387@nixpkgs.nixlore.dev>
In-Reply-To: <218617@nixpkgs.nixlore.dev>
References: <218617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218617#issuecomment-1450622387
X-GitHub-Login: x418
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also don't know if there's any other way, but I quite like using flakes & have recently been using the following workflow to work with older versions of terraform.  I have a couple of rudimentary nix flake templates in my private repo that I bootstrapped following the nix flake tutorial. 

1. Found the revision of packages for terraform 1.0.8 using the excellent (_but what sadly appears to be unmaintained_) https://lazamar.co.uk/nix-versions/ and created the following rudimentary flake (pinned to `1.0.8` which is the version I use on a daily basis). 

```
{
  description = "A flake for terraform pinned to specific version";

  inputs = {
    nixpkgs.url = "nixpkgs"; # Resolves to github:NixOS/nixpkgs
    # Helpers for system-specific outputs
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
     # Fetched via https://lazamar.co.uk/nix-versions/?channel=nixpkgs-unstable&package=terraform
      let oldPkgs = import (builtins.fetchTarball {
                                url = "https://github.com/NixOS/nixpkgs/archive/2cdd608fab0af07647da29634627a42852a8c97f.tar.gz";
                                sha256= "sha256:1szv364xr25yqlljrlclv8z2lm2n1qva56ad9vd02zcmn2pimdih";
                            }) { inherit system;};
      terraform_1_0_8 = oldPkgs.terraform;
      pkgs = nixpkgs.legacyPackages.x86_64-linux;
      in
      {
         devShell = pkgs.mkShell { buildInputs = [ terraform_1_0_8 pkgs.tflint pkgs.terraform-docs ]; };
      });
}
```
2. Added my private flake templates repo to the registry like so 
`nix registry add myflakes github:x418/nix-flake-templates`
3.  Then all I need to do after checking out a repo containing terraform modules is to run `nix flake init -t myflakes#terraform`. 
4. Use .envrc & direnv to enable automatically use the flake (The flake template repo already has an `.envrc` file with a `use flake` line)

So far, this is all I needed. But, I can imagine extending this to make it a bit more configurable with various version.

Hope that helps
