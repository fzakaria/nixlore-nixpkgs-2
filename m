From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: pass --with-build-sysroot=/
Date: Tue, 19 Jul 2022 22:40:29 +0000
Message-ID: <181943.rc925011818@nixpkgs.nixlore.dev>
In-Reply-To: <181943.rc924218916@nixpkgs.nixlore.dev>
References: <181943@nixpkgs.nixlore.dev> <181943.rc924218916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181943#discussion_r925011818
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
> @@ -114,6 +114,14 @@ let
> [...]
>  
> +    # cross-built gcc needs to be tricked as if it is built with headers
> +    # available in sysroot. For that we need to pass some --with-sysroot= value:
> +    #   https://github.com/NixOS/nixpkgs/pull/181802#issuecomment-1186822355
> +    # Without this flag --with-native-system-header-dir= has no effect
> +    # and target libc features are not detected like stack protector support
> +    ++ lib.optional (buildPlatform != hostPlatform && hostPlatform == targetPlatform)
> +      "--with-sysroot=/"

Not really, the [comment you added](https://github.com/NixOS/nixpkgs/pull/181943/commits/6313761ec0decaabe702d2b32140cd3e1cb8c2ab#diff-087aaf4dd2e95c4608bf01908e7c84f9a4b3af4a7b763ea4f0103fd696812641R117) doesn't explain why you picked `/`.

To the casual reader, it looks like you're telling a cross-compiler to use the native system's filesystem hierarchy -- i.e. making an incorrect assumption that `host==build`.

The key to understanding your trick is that sysroot gets prepended to native-system-header-dir.  There's also an unstated assumption that `native-system-header-dir` is an absolute path -- if it isn't, this breaks.  So the assumption should be stated, don't you think?
