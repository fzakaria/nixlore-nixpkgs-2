From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onlyoffice-bin: fixes Icon location
Date: Sun, 06 Nov 2022 18:36:57 +0000
Message-ID: <197434.rc1014874175@nixpkgs.nixlore.dev>
In-Reply-To: <197434.rc1003314706@nixpkgs.nixlore.dev>
References: <197434@nixpkgs.nixlore.dev> <197434.rc1003314706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197434#discussion_r1014874175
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

Assuming onlyoffice doens't provide icons of multiple sizes, it might be better to put the symlink in `$out/share/pixmaps/onlyoffice-desktopeditors.png` instead.
