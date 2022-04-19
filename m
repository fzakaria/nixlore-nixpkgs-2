From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jamesdsp: add PulseAudio support
Date: Tue, 19 Apr 2022 15:16:35 +0000
Message-ID: <163170.rc853198074@nixpkgs.nixlore.dev>
In-Reply-To: <163170.rc849849768@nixpkgs.nixlore.dev>
References: <163170@nixpkgs.nixlore.dev> <163170.rc849849768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163170#discussion_r853198074
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/jamesdsp/default.nix b/pkgs/applications/audio/jamesdsp/default.nix
> @@ -2,18 +2,29 @@
> [...]
> +, copyDesktopItems
> +, wrapGAppsHook
> +, usePipewire ? false
> +, usePulseaudio ? false
>  }:
>  
> -mkDerivation rec{
> +assert lib.asserts.assertMsg ((usePipewire||usePulseaudio)&&!(usePipewire&&usePulseaudio)) "You need to enable one and only one of pulseaudio or pipewire support";

I think it should be `(usePipewire != usePulseaudio) `
