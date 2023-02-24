From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc: rename enablePlugin to enablePlugins
Date: Fri, 24 Feb 2023 08:14:35 +0000
Message-ID: <217978.rc1116640752@nixpkgs.nixlore.dev>
In-Reply-To: <217978.patch.983b88d0ace3@nixpkgs.nixlore.dev>
References: <217978@nixpkgs.nixlore.dev> <217978.patch.983b88d0ace3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217978#discussion_r1116640752
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
> @@ -174,7 +174,7 @@ let
>        then ["--enable-multilib" "--disable-libquadmath"]
>        else ["--disable-multilib"])
>      ++ lib.optional (!enableShared) "--disable-shared"
> -    ++ lib.singleton (lib.enableFeature enablePlugin "plugin")
> +    ++ lib.singleton (lib.enableFeature enablePlugins "plugin")

While `gcc/gcc` has only `--enable-plugin` `m4` code contains both flags:

```
$ git grep plugin |& fgrep AC_ARG
config/gcc-plugin.m4:   AC_ARG_ENABLE(plugin,
config/plugins.m4:  AC_ARG_ENABLE([plugins],
```

It is really scary that `enablePlugins` enable not the one you expect from the name.

I find `enablePlugin` and `enablePlugins` equally non-descriptive for what it does. But at least `enablePlugin` matches the configure option. There are at least 3 things I know of that `gcc` has to do with plugins:

- `liblto_plugin.so`: `binutils` linker plugin
- plugin API
- `libcc1plugin.so`

I suggest picking something more distinctive across the 3. Maybe `enablePluginApi`? Or not do the rename at all.
