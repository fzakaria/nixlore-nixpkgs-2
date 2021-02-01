From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xserver: use modern video drivers
Date: Mon, 01 Feb 2021 14:00:05 +0000
Message-ID: <111551.rc567845550@nixpkgs.nixlore.dev>
In-Reply-To: <111551.patch.e3d705e60162@nixpkgs.nixlore.dev>
References: <111551@nixpkgs.nixlore.dev> <111551.patch.e3d705e60162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111551#discussion_r567845550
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

Just to summary the discussion of the other PR #100402:
- `amdgpu` and `radeon` works for both new and old AMD GPUs
- `nouveau` for NVIDIA GPUs
- `modesetting` for almost everything else
- `fbdev` is fallback if `modesetting` fails

`fbdev` seems a better fallback than `vesa` because VESA is only required for old BIOS systems (most GPUs should still support it though), while `fbdev` works almost every time there is a working framebuffer (i.e.: kernel TTY). It also seems compatible with EFI's framebuffer.
