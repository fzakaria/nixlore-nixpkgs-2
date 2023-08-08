From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] R: split tex output for use with texlive.combine
Date: Tue, 08 Aug 2023 10:40:28 +0000
Message-ID: <247359.rc1286936903@nixpkgs.nixlore.dev>
In-Reply-To: <247359.rc1286563454@nixpkgs.nixlore.dev>
References: <247359@nixpkgs.nixlore.dev> <247359.rc1286563454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247359#discussion_r1286936903
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/R/default.nix b/pkgs/applications/science/math/R/default.nix
> @@ -89,6 +91,13 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    installTargets = [ "install" "install-info" "install-pdf" ];
>  
> +  # move tex files to $tex for use with texlive.combine
> +  # add link in $out since ${R_SHARE_DIR}/texmf is hardcoded in several places
> +  postInstall = ''
> +    mv -T "$out/lib/R/share/texmf" "$tex"

R already uses the "TeX Directory Structure", so the files are already in the correct location (which is `tex/latex` for the packages, `bibtex/...` for the bibtex stuff).
