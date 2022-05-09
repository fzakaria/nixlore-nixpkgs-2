From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixosTest reusable test setup via module system
Date: Mon, 09 May 2022 11:28:27 +0000
Message-ID: <171396.c1120978553@nixpkgs.nixlore.dev>
In-Reply-To: <171396@nixpkgs.nixlore.dev>
References: <171396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171396#issuecomment-1120978553
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As an example of a cleanup, in a proof of concept where I only refactored `makeTest` itself, I've simplified the interactivity duplication to a module:

```nix
{ config, lib, moduleType, ... }:
{
  options.interactive = mkOption {
    type = moduleType;
    description = ''
      A copy of all test options, that only apply when using the interactive test driver.
    '';
  };
  config = {
    interactive.qemu.package = pkgs.qemu;
    interactive.extraDriverArgs = ["--interactive"];
    passthru.driverInteractive = config.interactive.runner; # compat
  };
}
```

... thus removing interactivity as a responsibility of any Nix code that doesn't have anything to do with it, while logic that should be affected by interactivity can still set values for all options under `interactive.*`.
This capability also extends to users' tests, that can now customize the interactive test runner, similar to how users can customize `nixos-rebuild build-vm` by setting option values in the [`virtualisation.vmVariant`](https://github.com/NixOS/nixpkgs/pull/151082/files#diff-c4e7867373180169c0f6ba7aaa78186824f470175414d11efb7e72ad900fa666) namespace.
