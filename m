From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lunar-client: init at version 2.4.0
Date: Mon, 09 Nov 2020 20:58:21 +0000
Message-ID: <103229.rc520115782@nixpkgs.nixlore.dev>
In-Reply-To: <103229.patch.660864eb6f93@nixpkgs.nixlore.dev>
References: <103229@nixpkgs.nixlore.dev> <103229.patch.660864eb6f93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103229#discussion_r520115782
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/lunar-client/default.nix b/pkgs/games/lunar-client/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  appimageContents = appimageTools.extract {
> +    inherit name src;
> +  };
> +  src = fetchurl {
> +    url = "https://launcherupdates.lunarclientcdn.com/Lunar%20Client-${version}.AppImage";
> +    name = "lunar-client.AppImage";
> +    sha256 = "bb85a62127a9b3848cc60796c20ac75655794f1d3cd17cb6b5499bbf19d16019";
> +  };

```suggestion
  version = "2.4.0";

  desktopItem = makeDesktopItem {
    name = "Lunar Client";
    exec = "lunar-client";
    icon = "lunarclient";
    comment = "Optimized Minecraft Client for 1.7.10 and 1.8.9";
    desktopName = "Lunar Client";
    genericName = "Minecraft Client";
    categories = "Game;";
  };

  appimageContents = appimageTools.extract {
    inherit name src;
  };

  src = fetchurl {
    url = "https://launcherupdates.lunarclientcdn.com/Lunar%20Client-${version}.AppImage";
    name = "lunar-client.AppImage";
    sha256 = "bb85a62127a9b3848cc60796c20ac75655794f1d3cd17cb6b5499bbf19d16019";
  };
```
