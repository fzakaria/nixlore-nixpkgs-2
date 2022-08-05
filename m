From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_zynaddsubfx:_3.0.5_=E2=86=92_3.0.6?=
Date: Fri, 05 Aug 2022 19:03:16 +0000
Message-ID: <185159.rc939143926@nixpkgs.nixlore.dev>
In-Reply-To: <185159.rc939097238@nixpkgs.nixlore.dev>
References: <185159@nixpkgs.nixlore.dev> <185159.rc939097238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185159#discussion_r939143926
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/zynaddsubfx/default.nix b/pkgs/applications/audio/zynaddsubfx/default.nix
> @@ -87,29 +95,37 @@ in stdenv.mkDerivation rec {
> [...]
>    '';
>  
> +  # Use Zyn-Fusion logo for zest build
> +  # Manually derived from https://github.com/mruby-zest/mruby-zest-build/blob/3.0.6/src/mruby-zest/example/ZynLogo.qml#L65-L97
> +  postInstall = lib.optionalString (guiModule == "zest") ''
> +    rm -r "$out/share/pixmaps"
> +    mkdir -p "$out/share/icons/hicolor/scalable/apps"
> +    cp ${./ZynLogo.svg} "$out/share/icons/hicolor/scalable/apps/zynaddsubfx.svg"

There's no SVG logo to fetch. I had to manually write the SVG by using the code that draws it in-app as a reference: https://github.com/mruby-zest/mruby-zest-build/blob/3.0.6/src/mruby-zest/example/ZynLogo.qml#L65-L97.
