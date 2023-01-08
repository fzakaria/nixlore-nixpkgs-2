From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulseview: fix hash of the patch
Date: Sun, 08 Jan 2023 18:15:15 +0000
Message-ID: <209714.c1374895466@nixpkgs.nixlore.dev>
In-Reply-To: <209714@nixpkgs.nixlore.dev>
References: <209714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209714#issuecomment-1374895466
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fetchpatch` is not equivalent to `nix-prefetch-url`, some normalization are made before computing the checksum.

https://github.com/NixOS/nixpkgs/blob/9b6e1c2f51b2a6bc9c5cf3d576adf1271c49a367/doc/builders/fetchers.chapter.md#fetchpatch-fetchpatch

> Is there something different about we should generate hashes for patches?

I generally just leave an empty string and attempt to build the derivation. `nix-build` complains with expected hash.
