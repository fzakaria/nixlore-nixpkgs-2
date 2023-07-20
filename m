From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] steam: make steam.desktop runnable (Fixes SteamVR app launching issue)
Date: Thu, 20 Jul 2023 14:55:55 +0000
Message-ID: <244474.rc1269586292@nixpkgs.nixlore.dev>
In-Reply-To: <244474@nixpkgs.nixlore.dev>
References: <244474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244474#discussion_r1269586292
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/steam/steam.nix b/pkgs/games/steam/steam.nix
> @@ -37,6 +37,7 @@ in stdenv.mkDerivation {
>      # this just installs a link, "steam.desktop -> /lib/steam/steam.desktop"
>      rm $out/share/applications/steam.desktop
>      sed -e 's,/usr/bin/steam,steam,g' steam.desktop > $out/share/applications/steam.desktop
> +    chmod +x $out/share/applications/steam.desktop

```suggestion
    # required by SteamVR app
    chmod +x $out/share/applications/steam.desktop
```
