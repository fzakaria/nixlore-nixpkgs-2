From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rust: fix rust cross-compile
Date: Mon, 08 Jun 2020 04:35:27 +0000
Message-ID: <89582.rc436452755@nixpkgs.nixlore.dev>
In-Reply-To: <89582.patch.f2a33e4486b4@nixpkgs.nixlore.dev>
References: <89582@nixpkgs.nixlore.dev> <89582.patch.f2a33e4486b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89582#discussion_r436452755
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
> @@ -58,8 +58,9 @@ let
>        "--with-gnu-as"
>        "--with-gnu-ld"
>        "--disable-debug"
> -      "--enable-sjlj-exceptions"
>        "--disable-win32-registry"
> +    ] ++ lib.optionals (crossMingw && targetPlatform.isx86_32) [
> +      "--enable-sjlj-exceptions"

Can you put some/all of the commit message as a comment here? My rule of thumb is the language that describes the (new) *state* should be comments, while the language that describes the transition should be the commit message.
