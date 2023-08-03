From: "NANASHI0X74" <NANASHI0X74@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beeper: init at 3.71.16
Date: Thu, 03 Aug 2023 11:06:37 +0000
Message-ID: <241992.c1663786376@nixpkgs.nixlore.dev>
In-Reply-To: <241992@nixpkgs.nixlore.dev>
References: <241992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241992#issuecomment-1663786376
X-GitHub-Login: NANASHI0X74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've added wayland support: https://git.sr.ht/~fd/nix-configs/tree/main/item/custompkgs/beeper/default.nix

I've tried copying your expression and added `(pkgs.callPackage ../custompkgs/beeper {inherit pkgs;})` to environment.systemPackages, but got
```
  error: A definition for option `environment.systemPackages."[definition 5-entry 25]"' is not of type `package'. Definition values:
       - In `/nix/store/fc0ajx4015sh8i65iwb8qd3vap3wswpr-source/flake.nix':
           {
             override = <function, args: {config, lib, pkgs}>;
             overrideDerivation = <function>;
           }
```
Don't really understand why.
Tried using beeper from this branch, but got
```
warning: Git tree '/home/nanashi/Documents/projects/sysconf' is dirty
building the system configuration...
warning: Git tree '/home/nanashi/Documents/projects/sysconf' is dirty
error: hash mismatch in fixed-output derivation '/nix/store/zd9g17ai8v36ks2s8abgbsy19ha54wg3-x64.drv':
         specified: sha256-PNKmCWpRL1D2G/n2p1vmn//KIrW44RdsDT1AUl+GCMg=
            got:    sha256-/LwEfBrrSW0aJcgKRSiGbP9MWwzENMiWlfzhAu5utSA=
```
probably because it's using an unstable url?
