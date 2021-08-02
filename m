From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghc 8.x: fix cross compilation to windows
Date: Mon, 02 Aug 2021 00:55:05 +0000
Message-ID: <132199.rc680594779@nixpkgs.nixlore.dev>
In-Reply-To: <132199.rc680348980@nixpkgs.nixlore.dev>
References: <132199@nixpkgs.nixlore.dev> <132199.rc680348980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132199#discussion_r680594779
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.10.4.nix b/pkgs/development/compilers/ghc/8.10.4.nix
> @@ -122,7 +124,7 @@ let
>    # Use gold either following the default, or to avoid the BFD linker due to some bugs / perf issues.
>    # But we cannot avoid BFD when using musl libc due to https://sourceware.org/bugzilla/show_bug.cgi?id=23856
>    # see #84670 and #49071 for more background.
> -  useLdGold = targetPlatform.linker == "gold" || (targetPlatform.linker == "bfd" && !targetPlatform.isMusl);
> +  useLdGold = targetPlatform.linker == "gold" || (targetPlatform.linker == "bfd" && !targetPlatform.isMusl && !targetPlatform.isWindows);

I'm not sure. 

```
Configuring ghc-prim-0.6.1...
ghc-cabal: Cannot find the program 'ld'. User-specified path
'/nix/store/yacysa24iax63f6m3wcm1y3jbw181v81-x86_64-w64-mingw32-binutils-wrapper-2.35.1/bin/x86_64-w64-mingw32-ld.gold'
does not refer to an executable and the program is not on the system path.
```

It doesn't appear to be currently built for windows
```
$ ls /nix/store/yacysa24iax63f6m3wcm1y3jbw181v81-x86_64-w64-mingw32-binutils-wrapper-2.35.1/bin/
x86_64-w64-mingw32-as  x86_64-w64-mingw32-ld  x86_64-w64-mingw32-ld.bfd
```

I'm a bit confused on where `bfd` is even coming from if all of `binutils` is disabled for windows?
https://github.com/NixOS/nixpkgs/blob/3e593430e07f36e0edce525c256b20f27934ef3f/pkgs/development/tools/misc/binutils/default.nix#L180

Maybe it's somehow enabled elsewhere but with `gold = false`  ?
https://github.com/NixOS/nixpkgs/blob/3e593430e07f36e0edce525c256b20f27934ef3f/pkgs/development/tools/misc/binutils/default.nix#L7
