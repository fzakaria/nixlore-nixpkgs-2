From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jamesdsp: add PulseAudio support
Date: Tue, 08 Mar 2022 11:53:42 +0000
Message-ID: <163170.rc821590974@nixpkgs.nixlore.dev>
In-Reply-To: <163170.patch.9cb508adf7d2@nixpkgs.nixlore.dev>
References: <163170@nixpkgs.nixlore.dev> <163170.patch.9cb508adf7d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163170#discussion_r821590974
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/jamesdsp/default.nix b/pkgs/applications/audio/jamesdsp/default.nix
> @@ -2,18 +2,27 @@
> [...]
> +, copyDesktopItems
> +, wrapGAppsHook
> +, usePipewire ? false
> +, usePulseaudio ? false
>  }:
>  
> -mkDerivation rec{
> +mkDerivation rec {

```suggestion
assert lib.asserts.assertMsg ((usePipewire||usePulseaudio)&&!(usePipewire&&usePulseaudio)) "You need to enable one and only one of pulseaudio or pipewire support";
mkDerivation rec {
```
