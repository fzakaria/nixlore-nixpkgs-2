From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/epgstation: add a new option 'ffmpeg'
Date: Sat, 20 May 2023 22:36:36 +0000
Message-ID: <187120.rc1199667972@nixpkgs.nixlore.dev>
In-Reply-To: <187120.rc1199665463@nixpkgs.nixlore.dev>
References: <187120@nixpkgs.nixlore.dev> <187120.rc1199665463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187120#discussion_r1199667972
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

Practically, it's required for performance reasons. EPGStation streams videos, so it needs hardware accelerated encoding to get acceptable performance. ffmpeg-headless drops support for those, which is a deal breaker for this use case.
