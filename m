From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update hyprwm packages and nixos/hyprland
Date: Sat, 12 Aug 2023 18:34:12 +0000
Message-ID: <247008.rc1292429750@nixpkgs.nixlore.dev>
In-Reply-To: <247008.patch.d2eddd374f53@nixpkgs.nixlore.dev>
References: <247008@nixpkgs.nixlore.dev> <247008.patch.d2eddd374f53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247008#discussion_r1292429750
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/hyprwm/hyprland/wlroots.nix b/pkgs/applications/window-managers/hyprwm/hyprland/wlroots.nix
> @@ -38,76 +34,39 @@ let
> [...]
> -      ])
> -      ++ (lib.optionals nvidiaPatches [
> -        (fetchpatch {
> -          url = "https://aur.archlinux.org/cgit/aur.git/plain/0001-nvidia-format-workaround.patch?h=hyprland-nvidia-screenshare-git&id=2830d3017d7cdd240379b4cc7e5dd6a49cf3399a";
> -          sha256 = "A9f1p5EW++mGCaNq8w7ZJfeWmvTfUm4iO+1KDcnqYX8=";
> -        })
> +      ++ (lib.optionals enableNvidiaPatches [
> +        "${hyprland.src}/nix/patches/nvidia.patch"

`nix/patches/nvidia.patch` does not exist, do you mean `nix/patches/wlroots-nvidia.patch` here? https://github.com/hyprwm/Hyprland/tree/main/nix/patches
