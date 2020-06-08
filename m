From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rust: fix rust cross-compile
Date: Mon, 08 Jun 2020 04:36:29 +0000
Message-ID: <89582.rc436452925@nixpkgs.nixlore.dev>
In-Reply-To: <89582.patch.f2a33e4486b4@nixpkgs.nixlore.dev>
References: <89582@nixpkgs.nixlore.dev> <89582.patch.f2a33e4486b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89582#discussion_r436452925
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
> @@ -81,13 +82,14 @@ let
> [...]
>        "--enable-hash-synchronization"
>        "--enable-libssp"
>        "--disable-nls"
> -      "--with-dwarf2"
>        # To keep ABI compatibility with upstream mingw-w64
>        "--enable-fully-dynamic-string"
> +    ] ++ lib.optionals (crossMingw && targetPlatform.isx86_32) [
> +      "--enable-sjlj-exceptions"

Does this need to be here twice? I don't think so---I think it is just an artifact of us having not cleaned up the list yet out of laziness/avoiding mass rebuilds.
