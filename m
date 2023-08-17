From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: It is too easy to feed wrong hash into `fetchpatch`
Date: Thu, 17 Aug 2023 10:13:13 +0000
Message-ID: <249641.c1682016969@nixpkgs.nixlore.dev>
In-Reply-To: <249641@nixpkgs.nixlore.dev>
References: <249641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249641#issuecomment-1682016969
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> to always evaluate it even if it is already there

Note that evaluating is not enough, since fixed-output derivations have their hash derived from the *contents* of the built derivation. You'd have to fetch the thing again to know what hash it actually has.

I'm not aware of a Nix option to rebuild every FOD, but you probably don't want that either. [`invalidateFetcherByDrvHash`](https://nixos.org/manual/nixpkgs/unstable/#tester-invalidateFetcherByDrvHash) might be useful.

Some documentation: https://nixos.org/manual/nix/unstable/language/advanced-attributes#adv-attr-outputHash

> nixpkgs example of dwm patches uses `fetchpatch` with a hash from unprocessed patch

~How can you tell?~ Indeed
