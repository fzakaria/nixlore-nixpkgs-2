From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ipe: add desktop file
Date: Sat, 16 Oct 2021 16:25:50 +0000
Message-ID: <141879.rc730283511@nixpkgs.nixlore.dev>
In-Reply-To: <141879.patch.942b9154467b@nixpkgs.nixlore.dev>
References: <141879@nixpkgs.nixlore.dev> <141879.patch.942b9154467b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141879#discussion_r730283511
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/ipe/default.nix b/pkgs/applications/graphics/ipe/default.nix
> @@ -50,7 +68,13 @@ mkDerivation rec {
>  
>    enableParallelBuilding = true;
>  
> -  # TODO: make .desktop entry
> +  postInstall = ''
> +    mkdir -p $out/share
> +    ln -s ${desktopItem}/share/applications $out/share/

Use copyDesktopItems instead.
