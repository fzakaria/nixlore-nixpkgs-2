From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] processing: 3 -> 4
Date: Sat, 13 Nov 2021 18:24:48 +0000
Message-ID: <145778.rc748750939@nixpkgs.nixlore.dev>
In-Reply-To: <145778.patch.2bfce4781795@nixpkgs.nixlore.dev>
References: <145778@nixpkgs.nixlore.dev> <145778.patch.2bfce4781795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145778#discussion_r748750939
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/processing/default.nix b/pkgs/applications/graphics/processing/default.nix
> @@ -1,73 +1,94 @@
> [...]
> -    ln -s ${jdk} $out/${pname}/java
> -
> +    ln -s ${jdk11} $out/${pname}/java
>      makeWrapper $out/${pname}/processing      $out/bin/processing \
> -        --prefix XDG_DATA_DIRS : ${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name} \
> -        --prefix _JAVA_OPTIONS " " -Dawt.useSystemAAFontSettings=lcd \
> -        --prefix LD_LIBRARY_PATH : ${libXxf86vm}/lib
> +      --prefix XDG_DATA_DIRS : ${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name} \

use `wrapGAppsHook` and set `dontWrapGApps = true;` and add `''${gappsWrapperArgs[@]}` to here
