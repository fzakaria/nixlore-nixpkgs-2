From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk3: support cross-compilation
Date: Tue, 28 Dec 2021 15:29:38 +0000
Message-ID: <148618.rc775960677@nixpkgs.nixlore.dev>
In-Reply-To: <148618.patch.d97e95e86298@nixpkgs.nixlore.dev>
References: <148618@nixpkgs.nixlore.dev> <148618.patch.d97e95e86298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148618#discussion_r775960677
X-GitHub-Login: jtojnar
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

This looks like it could easily replace more than we want. Perhaps use a patch?
