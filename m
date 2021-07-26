From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gnat{6,9,10,11}: support building a cross-compiler
Date: Mon, 26 Jul 2021 09:05:09 +0000
Message-ID: <131136.rc676423770@nixpkgs.nixlore.dev>
In-Reply-To: <131136.rc676379955@nixpkgs.nixlore.dev>
References: <131136@nixpkgs.nixlore.dev> <131136.rc676379955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131136#discussion_r676423770
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/10/default.nix b/pkgs/development/compilers/gcc/10/default.nix
> @@ -156,7 +156,9 @@ stdenv.mkDerivation ({
>  
>    depsBuildBuild = [ buildPackages.stdenv.cc ];
>    nativeBuildInputs = [ texinfo which gettext ]
> -    ++ (optional (perl != null) perl);
> +    ++ (optional (perl != null) perl)
> +    ++ (optional langAda gnatboot)

Won't start to reformat the gcc expression in this change, let's keep it consistent in itself.
