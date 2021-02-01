From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xserver: use modern video drivers
Date: Mon, 01 Feb 2021 17:09:10 +0000
Message-ID: <111551.rc567992864@nixpkgs.nixlore.dev>
In-Reply-To: <111551.rc567845550@nixpkgs.nixlore.dev>
References: <111551@nixpkgs.nixlore.dev> <111551.rc567845550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111551#discussion_r567992864
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
> @@ -251,11 +251,10 @@ in
>  
>        videoDrivers = mkOption {
>          type = types.listOf types.str;
> -        # !!! We'd like "nv" here, but it segfaults the X server.
> -        default = [ "radeon" "cirrus" "vesa" "modesetting" ];
> +        default = [ "amdgpu" "radeon" "nouveau" "modesetting" "fbdev" ];

I don't think setting `vesa` by default affects #43984 it unless you actually use `vesa` driver, but it is still a good point.
