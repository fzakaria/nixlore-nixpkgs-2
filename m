From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: pass --with-build-sysroot=/
Date: Tue, 19 Jul 2022 08:35:36 +0000
Message-ID: <181943.rc924218916@nixpkgs.nixlore.dev>
In-Reply-To: <181943.patch.34636efceda7@nixpkgs.nixlore.dev>
References: <181943@nixpkgs.nixlore.dev> <181943.patch.34636efceda7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181943#discussion_r924218916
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

```suggestion
      # When host!=build or build!=target, gcc ignores --native-system-header-dir
      # unless we provide --with-sysroot, which will be automatically prepended
      # to it.  Since we pass a store path for --native-system-header-dir, which
      # is always an absolute path, prepending an additional "/" has no effect.
      "--with-sysroot=/"
```

Your trick is very clever!  In fact it is so clever that I think we should explain it in a comment in the code in addition to the commit message.  I read the code first and was very confused; then I read the commit message and it all made sense.
