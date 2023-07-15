From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: deduplicate top-level expressions
Date: Sat, 15 Jul 2023 08:24:27 +0000
Message-ID: <243607.rc1264359421@nixpkgs.nixlore.dev>
In-Reply-To: <243607.patch.c2d1d8b7519b@nixpkgs.nixlore.dev>
References: <243607@nixpkgs.nixlore.dev> <243607.patch.c2d1d8b7519b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243607#discussion_r1264359421
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15411,145 +15411,41 @@ with pkgs;
> [...]
> +            libcCross = if stdenv.targetPlatform != stdenv.buildPlatform then libcCross else null;
> +            threadsCross = if stdenv.targetPlatform != stdenv.buildPlatform then threadsCrossFor version else { };
> +            isl = if      stdenv.isDarwin then null
> +                  else if    atLeast "9"   then isl_0_20
> +                  else if    atLeast "7"   then isl_0_17
> +                  else if    atLeast "6"   then (if stdenv.targetPlatform.isRedox then isl_0_17 else isl_0_14)
> +                  else if    atLeast "4.9" then isl_0_11
> +                  else            /* "4.8" */   isl_0_14;


> The ISL version we are using jumps backward from 0.14 on gcc48 to 0.11 on gcc49, then forward again at gcc6. If gcc49 cannot use isl 0.14 why is gcc48 able to? I doubt this is right, but if it is there should be an explanatory comment, and I found none.
