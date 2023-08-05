From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] file: 5.44 -> 5.45
Date: Sat, 05 Aug 2023 07:53:38 +0000
Message-ID: <247040.rc1284994554@nixpkgs.nixlore.dev>
In-Reply-To: <247040.rc1284503206@nixpkgs.nixlore.dev>
References: <247040@nixpkgs.nixlore.dev> <247040.rc1284503206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247040#discussion_r1284994554
X-GitHub-Login: doronbehar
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

> Unfortunately links like [file/file@`218fdf8`.patch](https://github.com/file/file/commit/218fdf813fd5ccecbb8887a1b62509cd1c6dd3a1.patch) are not guaranteed to be stable from one to another `github` release

Interesting.. Any idea why is that? What about https://github.com/file/file/commit/218fdf813fd5ccecbb8887a1b62509cd1c6dd3a1.diff ? Seems without metadata to me.
