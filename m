From: "js6pak" <js6pak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rust: fix rust cross-compile
Date: Sat, 19 Apr 2025 17:03:46 +0000
Message-ID: <89582.rc2051529707@nixpkgs.nixlore.dev>
In-Reply-To: <89582.rc2051529534@nixpkgs.nixlore.dev>
References: <89582@nixpkgs.nixlore.dev> <89582.rc2051529534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89582#discussion_r2051529707
X-GitHub-Login: js6pak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
> @@ -80,14 +98,6 @@ let
>      ] ++ lib.optionals (targetPlatform.libc == "musl") [
>        # musl at least, disable: https://git.buildroot.net/buildroot/commit/?id=873d4019f7fb00f6a80592224236b3ba7d657865
>        "--disable-libmpx"
> -    ] ++ lib.optionals crossMingw [
> -      "--enable-sjlj-exceptions"
> -      "--enable-hash-synchronization"
> -      "--enable-libssp"
> -      "--disable-nls"

It was done in @angerman's commit here [`f2a33e4` (#89582)](https://github.com/NixOS/nixpkgs/pull/89582/commits/f2a33e4486b40434241b964be5c685600c84c3a7), with no comment
