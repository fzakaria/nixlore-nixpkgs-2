From: "gabysbrain" <gabysbrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] imagej: fix crash with opening dialogs
Date: Wed, 27 Oct 2021 10:18:22 +0000
Message-ID: <142841.rc737320893@nixpkgs.nixlore.dev>
In-Reply-To: <142841.rc735675346@nixpkgs.nixlore.dev>
References: <142841@nixpkgs.nixlore.dev> <142841.rc735675346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142841#discussion_r737320893
X-GitHub-Login: gabysbrain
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

I didn't realize including both wrappers would do that. Should be fixed now
