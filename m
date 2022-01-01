From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kotatogram-desktop: 1.4.1 -> 1.4.9 and add Darwin support
Date: Sat, 01 Jan 2022 14:04:29 +0000
Message-ID: <148672.rc777111729@nixpkgs.nixlore.dev>
In-Reply-To: <148672.patch.1a8e99e7f84d@nixpkgs.nixlore.dev>
References: <148672@nixpkgs.nixlore.dev> <148672.patch.1a8e99e7f84d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148672#discussion_r777111729
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix
> @@ -1,53 +1,230 @@
> [...]
> +      --replace 'COMMAND iconutil' 'COMMAND png2icns'
>      substituteInPlace Telegram/CMakeLists.txt \
> -      --replace '"''${TDESKTOP_LAUNCHER_BASENAME}.appdata.xml"' '"''${TDESKTOP_LAUNCHER_BASENAME}.metainfo.xml"'
> +      --replace '--convert icns' ""
> +    substituteInPlace Telegram/CMakeLists.txt \
> +      --replace '--output AppIcon.icns' 'AppIcon.icns'
> +    substituteInPlace Telegram/CMakeLists.txt --replace "\''${appicon_path}" \
> +      "\''${appicon_path}/icon_16x16.png \''${appicon_path}/icon_32x32.png \''${appicon_path}/icon_128x128.png \''${appicon_path}/icon_256x256.png \''${appicon_path}/icon_512x512.png"

```suggestion
      --replace '--convert icns' "" \
      --replace '--output AppIcon.icns' 'AppIcon.icns' \
     --replace "\''${appicon_path}" "\''${appicon_path}/icon_16x16.png \''${appicon_path}/icon_32x32.png \''${appicon_path}/icon_128x128.png \''${appicon_path}/icon_256x256.png \''${appicon_path}/icon_512x512.png"
```
