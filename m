From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whalebird: 4.6.0 -> 4.6.5
Date: Wed, 28 Sep 2022 17:12:08 +0000
Message-ID: <193281.rc982668800@nixpkgs.nixlore.dev>
In-Reply-To: <193281.patch.b1571315968a@nixpkgs.nixlore.dev>
References: <193281@nixpkgs.nixlore.dev> <193281.patch.b1571315968a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193281#discussion_r982668800
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/whalebird/default.nix b/pkgs/applications/misc/whalebird/default.nix
> @@ -1,22 +1,25 @@
> -{ lib, stdenv, fetchurl, autoPatchelfHook, makeDesktopItem, copyDesktopItems, makeWrapper, electron
> +{ lib, stdenv, fetchurl, autoPatchelfHook, makeDesktopItem, copyDesktopItems, makeWrapper, electron_19
>  , nodePackages, alsa-lib, gtk3, libdbusmenu, libxshmfence, mesa, nss }:
>  
> +let
> +  electron = electron_19;
> +in

To update the Electron version, you should go to `pkgs/top-level/all-packages.nix`, and edit the `whalebird` line like this:

```
whalebird = callPackage ../applications/misc/whalebird {
  electron = electron_19;
};
```
