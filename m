From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: pass --with-build-sysroot=/
Date: Tue, 19 Jul 2022 08:03:54 +0000
Message-ID: <181943.rc924187495@nixpkgs.nixlore.dev>
In-Reply-To: <181943.rc924164192@nixpkgs.nixlore.dev>
References: <181943@nixpkgs.nixlore.dev> <181943.rc924164192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181943#discussion_r924187495
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
> @@ -114,6 +114,14 @@ let
> [...]
>        "--with-native-system-header-dir=${lib.getDev stdenv.cc.libc}/include"
>  
> +    # cross-built gcc needs to be tricked as if it is built with headers
> +    # available in sysroot. For that we need to pass some --with-sysroot= value:
> +    #   https://github.com/NixOS/nixpkgs/pull/181802#issuecomment-1186822355
> +    # Without this flag --with-native-system-header-dir= has no effect
> +    # and target libc features are not detected like stack protector support
> +    ++ lib.optional (buildPlatform != hostPlatform && hostPlatform == targetPlatform)

I'll answer my own question here: because gcc's autoconfery is kind of a pain.  There are [totally separate codepaths](https://gcc.gnu.org/git/?p=gcc.git;a=blob;f=gcc/configure.ac;h=446747311a6aec3c810ad6aa4190f7bd383b94f7;hb=HEAD#l2446) for `host==target` and `host!=target`.  Cross-built-native-compilers are not simply a special case of canadian cross compilers.
