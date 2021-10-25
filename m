From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] imagej: fix crash with opening dialogs
Date: Mon, 25 Oct 2021 14:45:07 +0000
Message-ID: <142841.rc735675346@nixpkgs.nixlore.dev>
In-Reply-To: <142841.patch.8fa0127ca9d6@nixpkgs.nixlore.dev>
References: <142841@nixpkgs.nixlore.dev> <142841.patch.8fa0127ca9d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142841#discussion_r735675346
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/imagej/default.nix b/pkgs/applications/graphics/imagej/default.nix
> @@ -21,7 +23,7 @@ in stdenv.mkDerivation rec {
>      url = "https://wsr.imagej.net/distros/cross-platform/ij${version}.zip";
>      sha256 = "sha256-MGuUdUDuW3s/yGC68rHr6xxzmYScUjdXRawDpc1UQqw=";
>    };
> -  nativeBuildInputs = [ copyDesktopItems makeWrapper unzip ];
> +  nativeBuildInputs = [ copyDesktopItems makeWrapper unzip glib wrapGAppsHook ];

This will double wrap the binaries. Pleae add the arguments to makeWrapper.
