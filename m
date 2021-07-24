From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] ghc: mark broken for musl + integer-simple builds
Date: Sat, 24 Jul 2021 06:15:56 +0000
Message-ID: <130441.rc675956058@nixpkgs.nixlore.dev>
In-Reply-To: <130441.rc674821093@nixpkgs.nixlore.dev>
References: <130441@nixpkgs.nixlore.dev> <130441.rc674821093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130441#discussion_r675956058
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.10.4.nix b/pkgs/development/compilers/ghc/8.10.4.nix
> @@ -309,6 +309,10 @@ stdenv.mkDerivation (rec {
>      maintainers = with lib.maintainers; [ marcweber andres peti ];
>      timeout = 24 * 3600;
>      inherit (ghc.meta) license platforms;
> +
> +    # integer-simple builds broken when compiling with non-static musl.
> +    # See https://github.com/NixOS/nixpkgs/pull/129606#issuecomment-881323743.
> +    broken = enableIntegerSimple && targetPlatform.isMusl && !targetPlatform.isStatic;

That makes sense.  I rebased and made this fix in 67b38e144a681c34.
