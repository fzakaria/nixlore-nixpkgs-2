From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] file: 5.44 -> 5.45
Date: Fri, 04 Aug 2023 18:07:03 +0000
Message-ID: <247040.rc1284711987@nixpkgs.nixlore.dev>
In-Reply-To: <247040.rc1284503206@nixpkgs.nixlore.dev>
References: <247040@nixpkgs.nixlore.dev> <247040.rc1284503206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247040#discussion_r1284711987
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/file/default.nix b/pkgs/tools/misc/file/default.nix
> @@ -7,31 +7,24 @@
> [...]
> -    # Backport fix for --uncompress always detecting contents as "empty"
> -    (fetchurl {
> -      url = "https://gitweb.gentoo.org/repo/gentoo.git/plain/sys-apps/file/files/file-5.44-decompress-empty.patch?h=dfc57da515a2aaf085bea68267cc727f1bfaa691";
> -      hash = "sha256-fUzRQAlLWczBmR5iA1Gk66mHjP40MJcMdgCtm2+u1SQ=";
> -    })
> +    # Upstream patch to fix 32-bit tests.
> +    # WIll be included in 5.46+ releases.
> +    ./32-bit-time_t.patch

`fetchurl` would be fine if we fetched a file with known contents upfront. The gentoo patch was a static file in their repository.

Unfortunately links like https://github.com/file/file/commit/218fdf813fd5ccecbb8887a1b62509cd1c6dd3a1.patch are not guaranteed to be stable from one to another `github` release and thus `fetchurl` will fail it's hash from time to time (when metadata around the patch changes). `fetchpatch` is usually a solution for cases like those as it strips metadata first and then calculates the hash). But `fetchpatch` is not available for `stdenv` closure.
