From: "yannham" <yannham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] glibc: implement `LD_FALLBACK_PATH` environment variable
Date: Sun, 07 Jan 2024 16:59:32 +0000
Message-ID: <248547.rc1444039556@nixpkgs.nixlore.dev>
In-Reply-To: <248547.patch.5fe338f4f4bf@nixpkgs.nixlore.dev>
References: <248547@nixpkgs.nixlore.dev> <248547.patch.5fe338f4f4bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248547#discussion_r1444039556
X-GitHub-Login: yannham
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

Any reason to use `0x0a` here? It seems that all other tag values are exact powers of 2. In particular, some random enum just below this one in the original source also satisfies this property:

```c
{
    LA_SYMB_NOPLTENTER = 0x01,        /* la_pltenter will not be called.  */
    LA_SYMB_NOPLTEXIT = 0x02,        /* la_pltexit will not be called.  */
    LA_SYMB_STRUCTCALL = 0x04,        /* Return value is a structure.  */
    LA_SYMB_DLSYM = 0x08,        /* Binding due to dlsym call.  */
    LA_SYMB_ALTVALUE = 0x10        /* Value has been changed by a previous
                                   la_symbind call.  */
  };
  ```

I don't know the glibc enough to know if it relies on this property somewhere, fiddling with bits, but it would feel safer/more uniform to follow this apparent convention here as well:

```suggestion
+    LA_SER_FALLBACK = 0x10,	/* Directory from LD_FALLBACK_PATH.  */
```
