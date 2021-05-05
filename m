From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gfortran11, gnat11: init at 11.1.0
Date: Wed, 05 May 2021 03:24:32 +0000
Message-ID: <121759.rc626231534@nixpkgs.nixlore.dev>
In-Reply-To: <121759.patch.8cf144d1392e@nixpkgs.nixlore.dev>
References: <121759@nixpkgs.nixlore.dev> <121759.patch.8cf144d1392e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121759#discussion_r626231534
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/gnat-cflags-11.patch b/pkgs/development/compilers/gcc/gnat-cflags-11.patch
> @@ -0,0 +1,35 @@
> [...]
> +diff --git a/libada/Makefile.in b/libada/Makefile.in
> +index 522b9207326..ca866c74471 100644
> +--- a/libada/Makefile.in
> ++++ b/libada/Makefile.in
> +@@ -59,7 +59,7 @@ LDFLAGS=
> + CFLAGS=-g
> + PICFLAG = @PICFLAG@
> + GNATLIBFLAGS= -W -Wall -gnatpg -nostdinc

This is the difference that was preventing the previous patch from applying:

```diff
diff --git a/gcc/ada/gcc-interface/Makefile.in b/gcc/ada/gcc-interface/Makefile.in
index 3342e33b4b1..836fcbef400 100644
--- a/gcc/ada/gcc-interface/Makefile.in
+++ b/gcc/ada/gcc-interface/Makefile.in
@@ -110,7 +110,7 @@ NO_INLINE_ADAFLAGS = -fno-inline
 NO_OMIT_ADAFLAGS = -fno-omit-frame-pointer
 NO_SIBLING_ADAFLAGS = -fno-optimize-sibling-calls
 NO_REORDER_ADAFLAGS = -fno-toplevel-reorder
-GNATLIBFLAGS = -W -Wall -gnatpg -nostdinc
+GNATLIBFLAGS = -W -Wall -gnatg -nostdinc
 GNATLIBCFLAGS = -g -O2
 # Pretend that _Unwind_GetIPInfo is available for the target by default.  This
 # should be autodetected during the configuration of libada and passed down to
```

Perhaps there's a better way to handle this.
