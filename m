From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jamesdsp: add PulseAudio support
Date: Wed, 20 Apr 2022 17:58:06 +0000
Message-ID: <163170.rc854410448@nixpkgs.nixlore.dev>
In-Reply-To: <163170.rc849850491@nixpkgs.nixlore.dev>
References: <163170@nixpkgs.nixlore.dev> <163170.rc849850491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163170#discussion_r854410448
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/jamesdsp/default.nix b/pkgs/applications/audio/jamesdsp/default.nix
> @@ -29,13 +40,28 @@ mkDerivation rec{
> [...]
>  
> -  nativeBuildInputs = [ qmake pkg-config ];
> +  nativeBuildInputs = [
> +    qmake
> +    pkg-config
> +    wrapQtAppsHook
> +    copyDesktopItems
> +  ] ++ lib.optional usePulseaudio [ wrapGAppsHook ];

> One if for QT and one if for gnome. Which one are we using here?

We should use `wrapQtAppsHook`, this is a QT application，only Pulseaudio version need gst-plugins which  need `wrapGAppsHook`

Use `wrapGAppsHook` will override `wrapQtAppsHook`‘s work, It may be because I install `qt5Full` in my system, that software can actually run when `wrapQtAppsHook` become invalid
