From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc/common: add disableGdbPlugin option
Date: Tue, 21 Feb 2023 06:50:59 +0000
Message-ID: <216237.rc1112614178@nixpkgs.nixlore.dev>
In-Reply-To: <216237.rc1110914375@nixpkgs.nixlore.dev>
References: <216237@nixpkgs.nixlore.dev> <216237.rc1110914375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216237#discussion_r1112614178
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
> @@ -171,9 +173,8 @@ let
>        then ["--enable-multilib" "--disable-libquadmath"]
>        else ["--disable-multilib"])
>      ++ lib.optional (!enableShared) "--disable-shared"
> -    ++ [
> -      (lib.enableFeature enablePlugin "plugin")
> -    ]
> +    ++ [ (lib.enableFeature enablePlugin "plugin") ]
> +    ++ [ (lib.enableFeature enableGdbPlugin "libcc1") ]

> Generally I would suggest only providing `--disable-<foo>` variant and never use `--enable-<variant>` to rely on defaults for more obscure libraries as they frequently have somewhat complex support matrix.

Oh I get it; you see `enableFoo` as meaning not "enable `Foo`", but rather as "pass the `--enable-foo` flag, otherwise don't pass any `-foo` flag at all".

It's too bad that Nix doesn't have a ternary type, or let you treat `null` as a boolean.  Then we could use:

- `enableFoo=true` means pass `--enable-foo`
- `enableFoo=false` means pass `--disable-foo`
- `enableFoo=null` means pass nothing

Unfortunately if we do that right now, all of the boolean operations (like `assert enableFoo && enableBar -> enableBaz`) lines get junked up with extra tests to handle the `null` case.
