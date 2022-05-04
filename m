From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sweethome3d: fix impurity
Date: Wed, 04 May 2022 21:09:31 +0000
Message-ID: <171480.rc865388365@nixpkgs.nixlore.dev>
In-Reply-To: <171480.patch.1dcc140d7fd7@nixpkgs.nixlore.dev>
References: <171480@nixpkgs.nixlore.dev> <171480.patch.1dcc140d7fd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171480#discussion_r865388365
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sweethome3d/default.nix b/pkgs/applications/misc/sweethome3d/default.nix
> @@ -80,6 +84,10 @@ let
>          --prefix XDG_DATA_DIRS : "$XDG_ICON_DIRS:${gtk3.out}/share:${gsettings-desktop-schemas}/share:$out/share:$GSETTINGS_SCHEMAS_PATH" \
>          --add-flags "-Dsun.java2d.opengl=true -jar $out/share/java/${module}-${version}.jar -cp $out/share/java/Furniture.jar:$out/share/java/Textures.jar:$out/share/java/Help.jar -d${toString stdenv.hostPlatform.parsed.cpu.bits}"
>  
> +
> +      # remember the store paths found inside the .jar libraries
> +      cp .jar-paths $out

Can we find a better place for the file? Otherwise it ends up in ``/``.
