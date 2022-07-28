From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Support external bootloader backends (RFC-0125)
Date: Thu, 28 Jul 2022 16:25:42 +0000
Message-ID: <172237.c1198371467@nixpkgs.nixlore.dev>
In-Reply-To: <172237@nixpkgs.nixlore.dev>
References: <172237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172237#issuecomment-1198371467
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a small bug when using this on systems with no initrd, like nixos-on-wsl:

```
error: attribute 'initialRamdisk' missing

       at /nix/store/c9c7d2zfmjwcx3pmiygh06ggyhhwynwf-nixpkgs-patched/nixos/modules/system/activation/bootspec.nix:19:27:

           18|               kernelParams = config.boot.kernelParams;
           19|               initrd = "${config.system.build.initialRamdisk}/${config.system.boot.loader.initrdFile}";
             |                           ^
           20|               initrdSecrets = "${config.system.build.initialRamdiskSecretAppender}/bin/append-initrd-secrets";

       … while evaluating the attribute 'text' of the derivation 'boot.v1.json'

       at /nix/store/c9c7d2zfmjwcx3pmiygh06ggyhhwynwf-nixpkgs-patched/pkgs/stdenv/generic/make-derivation.nix:270:7:

          269|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          270|       name =
             |       ^
          271|         let

       … while evaluating the attribute 'v1.generator'

       at /nix/store/c9c7d2zfmjwcx3pmiygh06ggyhhwynwf-nixpkgs-patched/nixos/modules/system/activation/bootspec.nix:24:7:

           23|
           24|       generator =
             |       ^
           25|         let

       … while evaluating the attribute 'writer'

       at /nix/store/c9c7d2zfmjwcx3pmiygh06ggyhhwynwf-nixpkgs-patched/nixos/modules/system/activation/bootspec.nix:55:3:

           54|   # the path of the `toplevel` itself and the `init` executable).
           55|   writer = schemas.v1.generator;
             |   ^
           56| }

       … while evaluating the attribute 'buildCommand' of the derivation 'nixos-system-sayaka-wsl-22.11pre-git'

       at /nix/store/c9c7d2zfmjwcx3pmiygh06ggyhhwynwf-nixpkgs-patched/pkgs/stdenv/generic/make-derivation.nix:270:7:

          269|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          270|       name =
             |       ^
          271|         let
```
