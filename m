From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk3: support cross-compilation
Date: Tue, 28 Dec 2021 20:45:51 +0000
Message-ID: <148618.rc776067405@nixpkgs.nixlore.dev>
In-Reply-To: <148618.rc775960677@nixpkgs.nixlore.dev>
References: <148618@nixpkgs.nixlore.dev> <148618.rc775960677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148618#discussion_r776067405
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtk/3.x.nix b/pkgs/development/libraries/gtk/3.x.nix
> @@ -178,6 +189,10 @@ stdenv.mkDerivation rec {
>  
>      chmod +x ''${files[@]}
>      patchShebangs ''${files[@]}
> +  '' + lib.optionalString (stdenv.buildPlatform != stdenv.hostPlatform) ''
> +    # Tell the post-install script to use the build platform binaries rather than the host binaries.
> +    substituteInPlace meson.build \
> +      --replace "join_paths(gtk_prefix, get_option('bindir'))," "'${buildPackages.gtk3}/bin',"

I changed it to use a patch.
