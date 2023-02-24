From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc: rename enablePlugin to enablePlugins
Date: Fri, 24 Feb 2023 09:28:45 +0000
Message-ID: <217978.rc1116719553@nixpkgs.nixlore.dev>
In-Reply-To: <217978.rc1116640752@nixpkgs.nixlore.dev>
References: <217978@nixpkgs.nixlore.dev> <217978.rc1116640752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217978#discussion_r1116719553
X-GitHub-Login: ghost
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

Yikes, I didn't know that there was an `--enable-plugin` in there.
