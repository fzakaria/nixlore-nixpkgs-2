From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfig: Install icons and fix desktop file
Date: Wed, 23 Mar 2022 02:39:23 +0000
Message-ID: <165317.rc832794290@nixpkgs.nixlore.dev>
In-Reply-To: <165317.patch.974ede575bbe@nixpkgs.nixlore.dev>
References: <165317@nixpkgs.nixlore.dev> <165317.patch.974ede575bbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165317#discussion_r832794290
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/xfig/default.nix b/pkgs/applications/graphics/xfig/default.nix
> @@ -43,6 +45,19 @@ stdenv.mkDerivation rec {
> [...]
> +    mkdir -p $out/share/icons/hicolor/48x48/apps
> +    mkdir -p $out/share/icons/hicolor/64x64/apps
> +    convert doc/html/images/xfig-logo.png -geometry 16x16 \
> +      $out/share/icons/hicolor/16x16/apps/xfig.png
> +    convert doc/html/images/xfig-logo.png -geometry 22x22 \
> +      $out/share/icons/hicolor/22x22/apps/xfig.png
> +    convert doc/html/images/xfig-logo.png -geometry 48x48 \
> +      $out/share/icons/hicolor/48x48/apps/xfig.png

```suggestion
    for dimension in 16x16 22x22 48x48; do
      convert doc/html/images/xfig-logo.png -geometry $dimension\
        $out/share/icons/hicolor/16x16/apps/xfig.png
    done
```
