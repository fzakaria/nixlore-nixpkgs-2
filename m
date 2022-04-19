From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jamesdsp: add PulseAudio support
Date: Tue, 19 Apr 2022 15:19:06 +0000
Message-ID: <163170.rc853201122@nixpkgs.nixlore.dev>
In-Reply-To: <163170.rc849850491@nixpkgs.nixlore.dev>
References: <163170@nixpkgs.nixlore.dev> <163170.rc849850491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163170#discussion_r853201122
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

Maybe use `qtWrapperArgs` is better than `wrapGAppsHook`
