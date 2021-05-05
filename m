From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: native aarch64-darwin support
Date: Wed, 05 May 2021 02:42:39 +0000
Message-ID: <115235.rc626222443@nixpkgs.nixlore.dev>
In-Reply-To: <115235.patch.4aa95e33121c@nixpkgs.nixlore.dev>
References: <115235@nixpkgs.nixlore.dev> <115235.patch.4aa95e33121c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115235#discussion_r626222443
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/11/default.nix b/pkgs/development/compilers/gcc/11/default.nix
> @@ -103,9 +108,15 @@ stdenv.mkDerivation ({
> [...]
>  
> +  postPatch = ''
> +    configureScripts=$(find . -name configure)
> +    for configureScript in $configureScripts; do
> +      patchShebangs $configureScript
> +    done
> +  ''
>    # This should kill all the stdinc frameworks that gcc and friends like to

This section moved from pre to post patch, otherwise the changes in here invalidate the patch base.
