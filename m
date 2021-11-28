From: "qbg" <qbg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mathematica: Install desktop items
Date: Sun, 28 Nov 2021 14:08:50 +0000
Message-ID: <147641.rc757902386@nixpkgs.nixlore.dev>
In-Reply-To: <147641.rc757846416@nixpkgs.nixlore.dev>
References: <147641@nixpkgs.nixlore.dev> <147641.rc757846416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147641#discussion_r757902386
X-GitHub-Login: qbg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/mathematica/default.nix b/pkgs/applications/science/math/mathematica/default.nix
> @@ -92,6 +92,10 @@ stdenv.mkDerivation rec {
>      sed -i -e 's/^PATH=/# PATH=/' MathInstaller
>      sed -i -e 's/\/bin\/bash/\/bin\/sh/' MathInstaller
>  
> +    # Install the desktop items
> +    sed -i -e 's/Executables\/Mathematica/..\/..\/bin\/mathematica/' MathInstaller
> +    export XDG_DATA_HOME="$out/share"

There doesn't appear to be any option in `MathInstaller` for configuring where these files go. `MathInstaller` calls the `xdg-desktop-menu` script (and the like) to install these files.
