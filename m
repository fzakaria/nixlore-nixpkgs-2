From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libredirect: fix build with clang 16
Date: Wed, 26 Jul 2023 17:20:27 +0000
Message-ID: <243558.rc1275273019@nixpkgs.nixlore.dev>
In-Reply-To: <243558.patch.d02150a7831d@nixpkgs.nixlore.dev>
References: <243558@nixpkgs.nixlore.dev> <243558.patch.d02150a7831d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243558#discussion_r1275273019
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/libredirect/libredirect.c b/pkgs/build-support/libredirect/libredirect.c
> @@ -139,7 +139,7 @@ WRAPPER_DEF(open64)
>  
>  WRAPPER(int, openat)(int dirfd, const char * path, int flags, ...)
>  {
> -    int (*openat_real) (int, const char *, int, mode_t) = LOOKUP_REAL(openat);
> +    int (*openat_real) (int, const char *, int, ...) = LOOKUP_REAL(openat);

Eh, I expect someone was looking at Linux docs instead of POSIX.  I'm prone to doing that mistake, too.
