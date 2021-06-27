From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] imagej: 150 -> 153
Date: Sun, 27 Jun 2021 16:15:17 +0000
Message-ID: <128077.rc659344186@nixpkgs.nixlore.dev>
In-Reply-To: <128077.patch.796ae067c4b6@nixpkgs.nixlore.dev>
References: <128077@nixpkgs.nixlore.dev> <128077.patch.796ae067c4b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128077#discussion_r659344186
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/imagej/default.nix b/pkgs/applications/graphics/imagej/default.nix
> @@ -1,48 +1,68 @@
> [...]
> -    nativeBuildInputs = [ makeWrapper unzip ];
> +  src = fetchurl {
> +    url = "https://wsr.imagej.net/distros/cross-platform/ij${version}.zip";
> +    sha256 = "sha256-MGuUdUDuW3s/yGC68rHr6xxzmYScUjdXRawDpc1UQqw=";
> +  };
> +  nativeBuildInputs = [ copyDesktopItems makeWrapper unzip ];
> +  desktopItems = lib.optionalAttrs stdenv.isLinux [
> +    desktopItem

```suggestion
    (makeDesktopItem {
      name = "ImageJ";
      desktopName = "ImageJ";
      icon = "imagej";
      categories = "Science;Utility;Graphics;";
      exec = "imagej";
    })
```
