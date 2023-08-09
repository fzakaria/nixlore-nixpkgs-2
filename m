From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor-browser-bundle-bin: deprecate useHardenedMalloc
Date: Wed, 09 Aug 2023 19:50:52 +0000
Message-ID: <248040.rc1289124051@nixpkgs.nixlore.dev>
In-Reply-To: <248040.patch.4823d1bf38a9@nixpkgs.nixlore.dev>
References: <248040@nixpkgs.nixlore.dev> <248040.patch.4823d1bf38a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248040#discussion_r1289124051
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix b/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix
> @@ -56,7 +56,10 @@
>  , extraPrefs ? ""
>  }:
>  
> -let
> +lib.warnIf (useHardenedMalloc != false)

```suggestion
lib.warnIf (useHardenedMalloc != null)
```

and later:

```patch
-    WRAPPER_LD_PRELOAD=${lib.optionalString useHardenedMalloc
+    WRAPPER_LD_PRELOAD=${lib.optionalString (if useHardenedMalloc == null then false else useHardenedMalloc)
       "${graphene-hardened-malloc}/lib/libhardened_malloc.so"}
```
