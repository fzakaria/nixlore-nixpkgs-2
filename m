From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: deduplicate top-level expressions
Date: Sat, 15 Jul 2023 08:26:03 +0000
Message-ID: <243607.rc1264359592@nixpkgs.nixlore.dev>
In-Reply-To: <243607.patch.c2d1d8b7519b@nixpkgs.nixlore.dev>
References: <243607@nixpkgs.nixlore.dev> <243607.patch.c2d1d8b7519b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243607#discussion_r1264359592
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15411,145 +15411,41 @@ with pkgs;
> [...]
> +            reproducibleBuild = true;
> +            profiledCompiler = false;
> +            libcCross = if stdenv.targetPlatform != stdenv.buildPlatform then libcCross else null;
> +            threadsCross = if stdenv.targetPlatform != stdenv.buildPlatform then threadsCrossFor version else { };
> +            isl = if      stdenv.isDarwin then null
> +                  else if    atLeast "9"   then isl_0_20
> +                  else if    atLeast "7"   then isl_0_17
> +                  else if    atLeast "6"   then (if stdenv.targetPlatform.isRedox then isl_0_17 else isl_0_14)

gcc6 bumps to isl 0.17 *only if compiling for RedoxOS*.  This probably means that gcc6 is able to use isl 0.17 everywhere.  If not, there should have been a comment explaining why RedoxOS is special here.
