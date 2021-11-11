From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add support for cross compiling to ESP MCUs
Date: Thu, 11 Nov 2021 21:39:01 +0000
Message-ID: <144452.rc747833539@nixpkgs.nixlore.dev>
In-Reply-To: <144452.rc742103984@nixpkgs.nixlore.dev>
References: <144452@nixpkgs.nixlore.dev> <144452.rc742103984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144452#discussion_r747833539
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/8/default.nix b/pkgs/development/compilers/gcc/8/default.nix
> @@ -156,7 +163,8 @@ stdenv.mkDerivation ({
>  
>    depsBuildBuild = [ buildPackages.stdenv.cc ];
>    nativeBuildInputs = [ texinfo which gettext ]
> -    ++ (optional (perl != null) perl);
> +    ++ (optional (perl != null) perl)
> +    ++ (optional targetPlatform.isXtensa flex);

Done
