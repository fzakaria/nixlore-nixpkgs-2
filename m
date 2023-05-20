From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/epgstation: add a new option 'ffmpeg'
Date: Sat, 20 May 2023 23:22:54 +0000
Message-ID: <187120.rc1199671768@nixpkgs.nixlore.dev>
In-Reply-To: <187120.rc1199665463@nixpkgs.nixlore.dev>
References: <187120@nixpkgs.nixlore.dev> <187120.rc1199665463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187120#discussion_r1199671768
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/epgstation/default.nix b/nixos/modules/services/video/epgstation/default.nix
> @@ -87,6 +87,13 @@ in
>        description = "epgstation package to use";
>      };
>  
> +    ffmpeg = lib.mkOption {
> +      default = pkgs.ffmpeg-full;

Hardware acceleration usually comes via VAAPI or VDPAU/NVENC/NVDEC, all of which are support by `ffmpeg-headless`, so I'm not sure what you are missing.
