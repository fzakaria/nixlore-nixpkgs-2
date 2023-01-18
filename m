From: "hcsch" <hcsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-resolved: add mdns support option
Date: Wed, 18 Jan 2023 20:55:23 +0000
Message-ID: <211169.rc1080545259@nixpkgs.nixlore.dev>
In-Reply-To: <211169.rc1074035882@nixpkgs.nixlore.dev>
References: <211169@nixpkgs.nixlore.dev> <211169.rc1074035882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211169#discussion_r1080545259
X-GitHub-Login: hcsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/resolved.nix b/nixos/modules/system/boot/resolved.nix
> @@ -48,6 +48,20 @@ in
>        '';
>      };
>  
> +    services.resolved.mdns = mkOption {
> +      default = "true";
> +      example = "false";

I believe that you're suggesting this, because enabling mdns by default would enable resolving domains that wouldn't have resolved previously without a deliberate change by a nixos user, correct?
Do you happen to know why LLMNR is enabled by default, when that seems to be the rarer technology nowadays, compared to mdns (see [an article by someone who seems to be part of MS's Windows Core Networking team](https://techcommunity.microsoft.com/t5/networking-blog/aligning-on-mdns-ramping-down-netbios-name-resolution-and-llmnr/ba-p/3290816))?
