From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: pass --with-build-sysroot=/
Date: Thu, 21 Jul 2022 18:59:29 +0000
Message-ID: <181943.rc927012486@nixpkgs.nixlore.dev>
In-Reply-To: <181943.rc926990895@nixpkgs.nixlore.dev>
References: <181943@nixpkgs.nixlore.dev> <181943.rc926990895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181943#discussion_r927012486
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
> @@ -111,9 +111,30 @@ let
> [...]
> +      # cases. As a result libc headers don't get found for cross case
> +      # and many modern features get disabled (libssp is used instead of
> +      # target-specific implementations and similar). More details at:
> +      #   https://github.com/NixOS/nixpkgs/pull/181802#issuecomment-1186822355
> +      #
> +      # We pick "/" path to effectively avoid sysroot offset and make it work
> +      # as a native case.
> +      "--with-build-sysroot=/"

I don't think so. `$NIX_BUILD_TOP` is a temporary build directory. For example:

```
$ nix develop nixpkgs#hello
$$ echo $NIX_BUILD_TOP
/tmp/nix-shell.fofHiz
```

The goal here is not to prepend any real prefix and rely on absolute paths. I'm not sure `$NIX_BUILD_TOP` is ever useful for external paths.
