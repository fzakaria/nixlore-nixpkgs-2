From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc/common: add disableGdbPlugin option
Date: Tue, 21 Feb 2023 17:47:09 +0000
Message-ID: <216237.rc1113391468@nixpkgs.nixlore.dev>
In-Reply-To: <216237.rc1110914375@nixpkgs.nixlore.dev>
References: <216237@nixpkgs.nixlore.dev> <216237.rc1110914375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216237#discussion_r1113391468
X-GitHub-Login: trofi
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

Yeah, your change is exactly what I meant. Thank you!
