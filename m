From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jamesdsp: add PulseAudio support
Date: Wed, 13 Apr 2022 20:05:01 +0000
Message-ID: <163170.rc849850491@nixpkgs.nixlore.dev>
In-Reply-To: <163170.patch.9cb508adf7d2@nixpkgs.nixlore.dev>
References: <163170@nixpkgs.nixlore.dev> <163170.patch.9cb508adf7d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163170#discussion_r849850491
X-GitHub-Login: SuperSandro2000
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

You are sure about both hooks?
