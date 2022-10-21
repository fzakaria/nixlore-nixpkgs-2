From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] galaxy-buds-client: add desktop file
Date: Fri, 21 Oct 2022 00:08:48 +0000
Message-ID: <196986.rc1001233211@nixpkgs.nixlore.dev>
In-Reply-To: <196986.patch.0763b2b95707@nixpkgs.nixlore.dev>
References: <196986@nixpkgs.nixlore.dev> <196986.patch.0763b2b95707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196986#discussion_r1001233211
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/galaxy-buds-client/default.nix b/pkgs/applications/audio/galaxy-buds-client/default.nix
> @@ -23,20 +28,38 @@ buildDotnetModule rec {
> [...]
> +    gm convert $src/GalaxyBudsClient/Resources/icon_white.ico $out/share/icons/hicolor/256x256/apps/${exeName}.png
> +  '';
> +
> +  desktopItems = makeDesktopItem {
> +    name = exeName;
> +    exec = exeName;
> +    icon = exeName;
> +    desktopName = exeName;

```suggestion
    name = meta.mainProgram;
    exec = meta.mainProgram;
    icon = meta.mainProgram;
    desktopName = meta.mainProgram;
```
