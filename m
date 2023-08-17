From: "Niki4tap" <Niki4tap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: It is too easy to feed wrong hash into `fetchpatch`
Date: Thu, 17 Aug 2023 12:01:32 +0000
Message-ID: <249641.c1682162406@nixpkgs.nixlore.dev>
In-Reply-To: <249641@nixpkgs.nixlore.dev>
References: <249641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249641#issuecomment-1682162406
X-GitHub-Login: Niki4tap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> maybe it even works, cannot try right now

Following derivation builds (`nix-build ./file.nix`), if `nix-prefetch-url --type sha256 https://dwm.suckless.org/patches/steam/dwm-steam-6.2.diff` was executed before running it, otherwise it will fail with hash mismatch.
```nix
{pkgs? import <nixpkgs> {}}:
pkgs.dwm.overrideAttrs (oldAttrs: rec {
  patches = [
    (pkgs.fetchpatch {
      url = "https://dwm.suckless.org/patches/steam/dwm-steam-6.2.diff";
      sha256 = "1ld1z3fh6p5f8gr62zknx3axsinraayzxw3rz1qwg73mx2zk5y1f";
    })
  ];
})
```
