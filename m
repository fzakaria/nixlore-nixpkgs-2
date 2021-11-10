From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The NixOS SD image cannot be cross-compiled
Date: Wed, 10 Nov 2021 22:07:25 +0000
Message-ID: <106759.c965791629@nixpkgs.nixlore.dev>
In-Reply-To: <106759@nixpkgs.nixlore.dev>
References: <106759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106759#issuecomment-965791629
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On latest master (52c1e6486e34b3ee3adf5dd52983afe9737f004a), I don't see issues with `pkgsCross.aarch64-multiplatform`:
```
{ lib, pkgs, ... }:

{
  imports = [
    <nixpkgs/nixos/modules/installer/sd-card/sd-image-aarch64-installer.nix>
  ];

  nixpkgs = {
    crossSystem = lib.systems.examples.aarch64-multiplatform;
    localSystem = { system = "x86_64-linux"; };
  };
}
```
Built with: `nixos-rebuild -I nixos-config=configuration.nix -I nixpkgs=/path/to/nixpkgs --fast build`
