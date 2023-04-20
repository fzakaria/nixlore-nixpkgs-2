From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchpatch: always output in unified format
Date: Thu, 20 Apr 2023 18:51:43 +0000
Message-ID: <223966.c1516793770@nixpkgs.nixlore.dev>
In-Reply-To: <223966@nixpkgs.nixlore.dev>
References: <223966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223966#issuecomment-1516793770
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Doesn't this change the output hash?

For patches in context format? Of course, but those aren't consumable by the standard patch phase. It's possible that someone somewhere has hooked or replaced the standard patch phase with a command that does consume a context-format patch, in which case both that patching code and the hash would need to change (if `fetchpatch` is involved).

For patches already in unified format, no, it shouldn't:
```
$ nix-build -E 'with import <nixpkgs> {}; fetchpatch { url = "https://github.com/rhboot/efivar/commit/ca48d3964d26f5e3b38d73655f19b1836b16bd2d.patch"; hash = ""; }'
warning: found empty hash, assuming 'sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA='
this derivation will be built:
  /nix/store/gnh3kyy6wpvpqlg0mgyrc7fa4s6fdba0-ca48d3964d26f5e3b38d73655f19b1836b16bd2d.patch.drv
building '/nix/store/gnh3kyy6wpvpqlg0mgyrc7fa4s6fdba0-ca48d3964d26f5e3b38d73655f19b1836b16bd2d.patch.drv'...

trying https://github.com/rhboot/efivar/commit/ca48d3964d26f5e3b38d73655f19b1836b16bd2d.patch
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  1429  100  1429    0     0   9946      0 --:--:-- --:--:-- --:--:--  9993
error: hash mismatch in fixed-output derivation '/nix/store/gnh3kyy6wpvpqlg0mgyrc7fa4s6fdba0-ca48d3964d26f5e3b38d73655f19b1836b16bd2d.patch.drv':
         specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
            got:    sha256-DkNFIK4i7Eypyf2UeK7qHW36N2FSVRJ2rnOVLriWi5c=
```
```
$ nix-build -E 'with import ./. {}; fetchpatch { url = "https://github.com/rhboot/efivar/commit/ca48d3964d26f5e3b38d73655f19b1836b16bd2d.patch"; hash = ""; }'   
warning: found empty hash, assuming 'sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA='
this derivation will be built:
  /nix/store/iz1w9agd2xihf9pd0ylyyvnhh8vx2x0j-ca48d3964d26f5e3b38d73655f19b1836b16bd2d.patch.drv
building '/nix/store/iz1w9agd2xihf9pd0ylyyvnhh8vx2x0j-ca48d3964d26f5e3b38d73655f19b1836b16bd2d.patch.drv'...

trying https://github.com/rhboot/efivar/commit/ca48d3964d26f5e3b38d73655f19b1836b16bd2d.patch
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  1429  100  1429    0     0   6364      0 --:--:-- --:--:-- --:--:--  6379
error: hash mismatch in fixed-output derivation '/nix/store/iz1w9agd2xihf9pd0ylyyvnhh8vx2x0j-ca48d3964d26f5e3b38d73655f19b1836b16bd2d.patch.drv':
         specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
            got:    sha256-DkNFIK4i7Eypyf2UeK7qHW36N2FSVRJ2rnOVLriWi5c=
```
