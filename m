From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xserver: use modern video drivers
Date: Mon, 04 Jan 2021 18:06:20 +0000
Message-ID: <100402.rc551478489@nixpkgs.nixlore.dev>
In-Reply-To: <100402.rc526317841@nixpkgs.nixlore.dev>
References: <100402@nixpkgs.nixlore.dev> <100402.rc526317841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100402#discussion_r551478489
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
> @@ -248,11 +248,10 @@ in
>  
>        videoDrivers = mkOption {
>          type = types.listOf types.str;
> -        # !!! We'd like "nv" here, but it segfaults the X server.
> -        default = [ "radeon" "cirrus" "vesa" "modesetting" ];

Does `modesetting` support reclock/Vulkan in NVIDIA? If not, I am still in favor of adding them to `default`. The `default` exists to have at least something working for the user, however if the user wants to use proprietary solutions they can overwrite this setting (and this is why it exists in first place).

> If you cared about using libre software you would not have purchased NVIDIA in the first place.

Please, no pointing fingers here. I don't use NVIDIA GPUs in Linux exactly because of their bad behavior, but my employee for example gave me a laptop with NVIDIA GPU. There are probably other users out there in the same situation, and I think offering them a good default is better.

BTW, `nouveau` is the free driver for NVIDIA GPUs. Yeah, it is not supported by NVIDIA, but AFAIK it works well enough (not tested because I don't really use it for quite a long time).
