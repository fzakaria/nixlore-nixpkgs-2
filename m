From: "chrbauer" <chrbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: fix build for cross-ghc (target aarch64-android) for 8.10.7
Date: Sun, 26 Jun 2022 14:04:11 +0000
Message-ID: <179006.c1166543076@nixpkgs.nixlore.dev>
In-Reply-To: <179006@nixpkgs.nixlore.dev>
References: <179006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179006#issuecomment-1166543076
X-GitHub-Login: chrbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, let us first decide, whether we need this patch for ghc 8.10.7 and whether my patch is the correct approach or not. I understand that you say it is incorrect, but i think i could work. A better solution would be of course nicer, but I'm not sure what this solution would be. (Most likely to fix bintools to make the bintoolsFor redundant, but I don't know what effort this would be.)

My setup is quite difficult. But I managed to find a simple way to demonstrate the problem in NixOS 22.05:

```sh
nix-shell -p pkgsCross.aarch64-android-prebuilt.haskell.packages.ghc8107.ghc
```
This results in the following error:

```
error: attribute 'targetPrefix' missing

       at /nix/store/djjif9r889r2mgcqj0jmri74kmj1hifm-nixos-22.05/nixos/pkgs/development/compilers/ghc/8.10.7.nix:245:46:

          244|     export READELF="${targetCC.bintools.bintools}/bin/${targetCC.bintools.targetPrefix}readelf"
          245|     export STRIP="${bintoolsFor.strip}/bin/${bintoolsFor.strip.targetPrefix}strip"
             |                                              ^
          246|   '' + lib.optionalString (stdenv.targetPlatform.linker == "cctools") ''
(use '--show-trace' to show detailed location information)
```

Please advice how we should continue. If we agree on a solution I can rebase the patch and check the other compilers, ...
