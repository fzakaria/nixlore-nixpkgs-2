From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/epgstation: add a new option 'ffmpeg'
Date: Sun, 21 May 2023 05:21:18 +0000
Message-ID: <187120.rc1199698200@nixpkgs.nixlore.dev>
In-Reply-To: <187120.rc1199665463@nixpkgs.nixlore.dev>
References: <187120@nixpkgs.nixlore.dev> <187120.rc1199665463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187120#discussion_r1199698200
X-GitHub-Login: midchildan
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

Sorry, I missed that. Last time I checked, ffmpeg-headless didn't support libmfx and I misremembered that as not having support for hardware acceleration in general.

I'll fix it in https://github.com/NixOS/nixpkgs/pull/233053.
