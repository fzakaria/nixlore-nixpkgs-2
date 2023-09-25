From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mold: 2.1.0 -> 2.2.0 + refactor
Date: Mon, 25 Sep 2023 02:23:00 +0000
Message-ID: <257084.rc1335317542@nixpkgs.nixlore.dev>
In-Reply-To: <257084.patch.3fce3b9d135b@nixpkgs.nixlore.dev>
References: <257084@nixpkgs.nixlore.dev> <257084.patch.3fce3b9d135b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257084#discussion_r1335317542
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/mold/default.nix b/pkgs/development/tools/mold/default.nix
> @@ -1,25 +1,25 @@
> [...]
> +, testers
> +
>  , cmake
>  , mimalloc
> +, mold
>  , ninja
> -, openssl
>  , zlib

There is some choice to make about the dependencies that `mold` optionally bundles.

For example, see https://github.com/rui314/mold/commit/7f7a744ebb9875e77f862a12e2fb9ca48ac27e7e#diff-1e7de1ae2d059d21e1dd75d5812d5a34b0222cef273b7c3a2af62eb747f9d20aR124

> Find BLAKE3 cryptographic hash library. Just like zlib, if libblkae3.so # is not found, we compile a bundled one and statically-link it to mold.

It's the same with many other libaries (`zstd`, `tbb`, ...) and also `zlib`.
We give `zlib` here but not the others.
Shouldn't we remove `zlib` as well then in this case?

Both approaches are valid: Using `mold`'s bundled ones will make packaging easier, but using nixpkgs's ones will make patching security issues potentially better as it does not require relying on `mold` to make a new release.

In any case think we should mention this fact, and that it's done consciously for one of these reasons, in a comment so that it's clear to others.
