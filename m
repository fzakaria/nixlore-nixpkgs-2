From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: deduplicate top-level expressions
Date: Sat, 15 Jul 2023 08:26:15 +0000
Message-ID: <243607.rc1264359645@nixpkgs.nixlore.dev>
In-Reply-To: <243607.patch.c2d1d8b7519b@nixpkgs.nixlore.dev>
References: <243607@nixpkgs.nixlore.dev> <243607.patch.c2d1d8b7519b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243607#discussion_r1264359645
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15411,145 +15411,41 @@ with pkgs;
> [...]
> +                  else if    atLeast "6"   then (if stdenv.targetPlatform.isRedox then isl_0_17 else isl_0_14)
> +                  else if    atLeast "4.9" then isl_0_11
> +                  else            /* "4.8" */   isl_0_14;
> +          } // lib.optionalAttrs (version == "4.8") {
> +            texinfo = texinfo5; # doesn't validate since 6.1 -> 6.3 bump
> +          } // lib.optionalAttrs (version == "4.9") {
> +            # Build fails on Darwin with clang
> +            stdenv = if stdenv.isDarwin then gccStdenv else stdenv;

> gcc49 on Darwin uses gccStdenv because "build fails on Darwin with clang"; surely if that is the case then that is true for gcc48 as well, no?
