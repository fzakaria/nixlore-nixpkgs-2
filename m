From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] glibc: implement `LD_FALLBACK_PATH` environment variable
Date: Fri, 01 Mar 2024 09:20:24 +0000
Message-ID: <248547.rc1508708350@nixpkgs.nixlore.dev>
In-Reply-To: <248547.rc1444039556@nixpkgs.nixlore.dev>
References: <248547@nixpkgs.nixlore.dev> <248547.rc1444039556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248547#discussion_r1508708350
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/ld-fallback.patch b/pkgs/development/libraries/glibc/ld-fallback.patch
> @@ -0,0 +1,457 @@
> [...]
> +index 3b5954d981..d114e04095 100644
> +--- a/elf/link.h
> ++++ b/elf/link.h
> +@@ -130,6 +130,7 @@ enum
> +     LA_SER_LIBPATH = 0x02,	/* Directory from LD_LIBRARY_PATH.  */
> +     LA_SER_RUNPATH = 0x04,	/* Directory from RPATH/RUNPATH.  */
> +     LA_SER_CONFIG = 0x08,	/* Found through ldconfig.  */
> ++    LA_SER_FALLBACK = 0x0a,	/* Directory from LD_FALLBACK_PATH.  */

Fixed.
