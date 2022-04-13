From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jamesdsp: add PulseAudio support
Date: Wed, 13 Apr 2022 20:04:26 +0000
Message-ID: <163170.rc849849768@nixpkgs.nixlore.dev>
In-Reply-To: <163170.patch.9cb508adf7d2@nixpkgs.nixlore.dev>
References: <163170@nixpkgs.nixlore.dev> <163170.patch.9cb508adf7d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163170#discussion_r849849768
X-GitHub-Login: SuperSandro2000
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

This can be simplyfied to

```suggestion
assert lib.asserts.assertMsg (usePipewire && !usePulseaudio) "You need to enable one and only one of pulseaudio or pipewire support";
```
