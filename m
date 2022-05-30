From: "kip93" <kip93@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Test errors when building git from source on armv7l-linux
Date: Mon, 30 May 2022 12:55:25 +0000
Message-ID: <174934.c1141125202@nixpkgs.nixlore.dev>
In-Reply-To: <174934@nixpkgs.nixlore.dev>
References: <174934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174934#issuecomment-1141125202
X-GitHub-Login: kip93
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is exactly how I ended up working around the problem. Assuming that the unstable channel itself is tested on `x86_64` and `aarch64` before making it out to the public anyway, I wrote this `~/.config/nixpkgs/config.nix` to simply ignore test errors, with an added clause to check for the current system's arch to make it more portable:
```nix
{
  # Modify packages
  packageOverrides = pkgs:
    # Apply function to all packages
    builtins.mapAttrs
      (_: pkg:
        if
          # Is not one of the architectures tested on nixpkgs hydra
          # See https://hydra.nixos.org/jobset/nixpkgs/trunk#tabs-configuration & https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/release.nix
          (builtins.all (s: s != builtins.currentSystem) [ "x86_64-linux" "i686-linux" "aarch64-linux" "x86_64-darwin" ]) &&
          # Is an overridable package
          (builtins.isAttrs pkg) && (builtins.hasAttr "overrideAttrs" pkg) &&
          # Has got tests & has not yet been overriden (avoids infitite recursion)
          (((builtins.hasAttr "doCheck" pkg) && pkg.doCheck) || ((builtins.hasAttr "doInstallCheck" pkg) && pkg.doInstallCheck))

        then
          # Disable tests
          pkg.overrideAttrs (_: { doCheck = false; doInstallCheck = false; })

        else
          # Don't touch package
          pkg
      ) pkgs;
}
```
I could just hard-coded the packages that actually have failing tests and just disable those, but as you said code is not tested on `armv7l-linux` anyway, so might as well disable them all.

Disabling tests though has the drawback of changing the hash of the derivation itself, which for my use case is not ideal.

For the interpreter sandboxing problem, at first I just disabled it entirely since it was one of the suggested workarounds; now I tried to do the suggested approach of only allowing `/bin/sh` through the sandbox but no dice, feels like the options `sandbox-paths` and `extra-sandbox-paths` are ignored either when set on `/etc/nix/nix.conf` or via command line, resulting in the same invalid interpreter error. That is probably a conversation for another place, though.
