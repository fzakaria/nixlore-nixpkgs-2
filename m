From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: Fix sphinx and sphinx-rtd-theme deps for cross
Date: Mon, 17 Oct 2022 00:39:28 +0000
Message-ID: <191683.rc996536010@nixpkgs.nixlore.dev>
In-Reply-To: <191683.rc996526602@nixpkgs.nixlore.dev>
References: <191683@nixpkgs.nixlore.dev> <191683.rc996526602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191683#discussion_r996536010
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -50,7 +50,7 @@ stdenv.mkDerivation rec {
>  
>    depsBuildBuild = [ buildPackages.stdenv.cc ];
>  
> -  nativeBuildInputs = [ makeWrapper removeReferencesTo pkg-config flex bison meson ninja perl python3 python3.pkgs.sphinx python3.pkgs.sphinx-rtd-theme ]
> +  nativeBuildInputs = [ makeWrapper removeReferencesTo pkg-config flex bison meson ninja perl python3 buildPackages.python3.pkgs.sphinx buildPackages.python3.pkgs.sphinx-rtd-theme ]

Apparently only the argument `python3` is spliced, not the 'nested' derivations
