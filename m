From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] renoise: Add desktop item
Date: Tue, 16 Mar 2021 12:19:32 +0000
Message-ID: <115606.rc595115624@nixpkgs.nixlore.dev>
In-Reply-To: <115606.patch.d4b36e702626@nixpkgs.nixlore.dev>
References: <115606@nixpkgs.nixlore.dev> <115606.patch.d4b36e702626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115606#discussion_r595115624
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/renoise/default.nix b/pkgs/applications/audio/renoise/default.nix
> @@ -47,6 +47,16 @@ stdenv.mkDerivation rec {
> [...]
> +    mkdir -p $out/share/applications
> +    cp -r Installer/renoise.desktop $out/share/applications/renoise.desktop
> +
> +    # Desktop item icons
> +    mkdir -p $out/share/icons/hicolor/{48x48,64x64,128x128}/apps
> +    cp Installer/renoise-48.png $out/share/icons/hicolor/48x48/apps/renoise.png
> +    cp Installer/renoise-64.png $out/share/icons/hicolor/64x64/apps/renoise.png
> +    cp Installer/renoise-128.png $out/share/icons/hicolor/128x128/apps/renoise.png

```suggestion
    cp Installer/renoise-{48,64,128}.png $out/share/icons/hicolor/{48x48,64x64,128x128}/apps/renoise.png
```
