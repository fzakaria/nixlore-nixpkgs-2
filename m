From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The NixOS SD image cannot be cross-compiled
Date: Wed, 03 Nov 2021 17:12:31 +0000
Message-ID: <106759.c959744336@nixpkgs.nixlore.dev>
In-Reply-To: <106759@nixpkgs.nixlore.dev>
References: <106759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106759#issuecomment-959744336
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Question: How do you build this? I tried `nix-build configuration.nix` and `nixos-rebuild build -I nixos-config=configuration.nix -I nixpkgs=<path/to/nixpkgs>`, but I think I'm doing it wrong.

Edit: my configuration.nix:
```
{ lib, ... }:

{
  imports = [
    <nixpkgs/nixos/modules/installer/cd-dvd/sd-image-aarch64.nix>
  ];

  nixpkgs = {
    crossSystem = lib.systems.examples.aarch64-multiplatform;
    localSystem = { system = "x86_64-linux"; };
  };
}
```
Something is probably wrong there, since the configuration.nix atemu posted works fine.

The error I get with `nixos-rebuild`:

/run/current-system/sw/bin/nixos-rebuild: line 175: /tmp/nixos-rebuild.zSouvL/nix/bin/nix-build: cannot execute binary file: Exec format error
