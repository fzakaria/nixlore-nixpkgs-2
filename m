From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc/common: add disableGdbPlugin option
Date: Tue, 21 Feb 2023 21:44:24 +0000
Message-ID: <216237.rc1113599086@nixpkgs.nixlore.dev>
In-Reply-To: <216237.patch.24b07fc9e521@nixpkgs.nixlore.dev>
References: <216237@nixpkgs.nixlore.dev> <216237.patch.24b07fc9e521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216237#discussion_r1113599086
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
> @@ -172,9 +174,8 @@ let
>        then ["--enable-multilib" "--disable-libquadmath"]
>        else ["--disable-multilib"])
>      ++ lib.optional (!enableShared) "--disable-shared"
> -    ++ [
> -      (lib.enableFeature enablePlugin "plugin")
> -    ]
> +    ++ [ (lib.enableFeature enablePlugin "plugin") ]

```suggestion
    ++ lib.singleton (lib.enableFeature enablePlugin "plugin")
```
nit
