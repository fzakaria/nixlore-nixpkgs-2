From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Cinnamon v4.8
Date: Sun, 07 Feb 2021 18:19:17 +0000
Message-ID: <112147.rc571660802@nixpkgs.nixlore.dev>
In-Reply-To: <112147.rc571570584@nixpkgs.nixlore.dev>
References: <112147@nixpkgs.nixlore.dev> <112147.rc571570584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112147#discussion_r571660802
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/cinnamon-common/default.nix b/pkgs/desktops/cinnamon/cinnamon-common/default.nix
> @@ -156,6 +148,14 @@ stdenv.mkDerivation rec {
>      sed "s|/usr/bin|$out/bin|g" -i ./files/usr/share/xsessions/cinnamon.desktop ./files/usr/share/xsessions/cinnamon2d.desktop
>    '';
>  
> +  preFixup = '' # it looks for the lib in the wrong place
> +    pushd $out/lib
> +    for f in cinnamon/*; do

Yeah @mkg20001, seen this issue a couple times so it would be worth a patch to try.
