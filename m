From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sweethome3d: fix impurity
Date: Wed, 04 May 2022 21:54:41 +0000
Message-ID: <171480.rc865417208@nixpkgs.nixlore.dev>
In-Reply-To: <171480.rc865388365@nixpkgs.nixlore.dev>
References: <171480@nixpkgs.nixlore.dev> <171480.rc865388365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171480#discussion_r865417208
X-GitHub-Login: tpwrules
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

Would you be good with `/nix-support/depends`? I see it on #46141 and Bazel already uses it for this same purpose: https://github.com/NixOS/nixpkgs/blob/af56903adb67202dbca2a8b31d3b162b0ee71cd6/pkgs/development/tools/build-managers/bazel/bazel_0_26/default.nix#L379-L386
