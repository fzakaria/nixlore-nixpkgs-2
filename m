From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onlyoffice-bin: fixes Icon location
Date: Mon, 24 Oct 2022 13:28:30 +0000
Message-ID: <197434.rc1003314706@nixpkgs.nixlore.dev>
In-Reply-To: <197434.patch.59cf5102f01f@nixpkgs.nixlore.dev>
References: <197434@nixpkgs.nixlore.dev> <197434.patch.59cf5102f01f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197434#discussion_r1003314706
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/onlyoffice-bin/default.nix b/pkgs/applications/office/onlyoffice-bin/default.nix
> @@ -148,6 +148,7 @@ stdenv.mkDerivation rec {
>      ln -s $out/share/desktopeditors/DesktopEditors $out/bin/DesktopEditors
>  
>      substituteInPlace $out/share/applications/onlyoffice-desktopeditors.desktop \
> +      --replace "Icon=onlyoffice-desktopeditors" "Icon=$out/share/desktopeditors/asc-de-128.png" \

I'm not sure if there a nixpkgs policy on this, but know that .desktop files often get copied out of the nix store and into $HOME/(.config/autostart?) where the nix store path references in them bitrot and break.

I think a better way to handle this is to symlink the icon into a directory where icons are looked for, such as `$out/share/icons/hicolor/64x64/apps/onlyoffice-desktopeditors.png`, instead of changing the .desktop file.
