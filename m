From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azuredatastudio: 1.17.1 > 1.26.0
Date: Wed, 17 Feb 2021 13:36:49 +0000
Message-ID: <112139.rc577614971@nixpkgs.nixlore.dev>
In-Reply-To: <112139.patch.e6ac9ab5e8df@nixpkgs.nixlore.dev>
References: <112139@nixpkgs.nixlore.dev> <112139.patch.e6ac9ab5e8df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112139#discussion_r577614971
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/azuredatastudio/default.nix b/pkgs/applications/misc/azuredatastudio/default.nix
> @@ -104,12 +148,20 @@ stdenv.mkDerivation rec {
>        ${targetPath}/bin/${edition} \
>        $out/bin/azuredatastudio \
>        --set LD_LIBRARY_PATH ${rpath}
> +
> +    mkdir -p $out/share/applications
> +    ln -s $desktopItem/share/applications/azuredatastudio.desktop $out/share/applications/azuredatastudio.desktop
> +    ln -s $urlHandlerDesktopItem/share/applications/azuredatastudio-url-handler.desktop $out/share/applications/azuredatastudio-url-handler.desktop

Please use copyDesktopItems instead.
