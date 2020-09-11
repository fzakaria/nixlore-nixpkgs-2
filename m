From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] haskell-language-server, stylish-haskell: Fix build on GHC 8.10.*
Date: Fri, 11 Sep 2020 19:14:44 +0000
Message-ID: <97744.c691268151@nixpkgs.nixlore.dev>
In-Reply-To: <97744@nixpkgs.nixlore.dev>
References: <97744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97744#issuecomment-691268151
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@galagora It looks like on aarch64 https://github.com/NixOS/nixpkgs/issues/97407 still applies which means there's no working GHC on that platform so you can probably ignore it.

For the hash-mismatch - a hash returned by `nix-prefetch-url` is generally not suitable for use in `fetchpatch` which does additional post-processing to normalise the contents. However if you ran it locally `nix-prefetch-url` would register a fixed-output derivation in your store. When you feed that hash to `fetchpatch` Nix will see it already has it so won't do any work `fetchpatch` would normally do and just use it as is. On the builders, which don't have it yet, the patch will be fetched, post-processed, which will produce different output with different hash.

You should be able to reproduce it locally if you delete the result of `nix-prefetch-url` from your store (`nix-store --delete` on the result).
