From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: build more Vulkan drivers on aarch64-linux
Date: Fri, 02 Dec 2022 22:48:14 +0000
Message-ID: <200356.rc1038608502@nixpkgs.nixlore.dev>
In-Reply-To: <200356.rc1018015813@nixpkgs.nixlore.dev>
References: <200356@nixpkgs.nixlore.dev> <200356.rc1018015813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200356#discussion_r1038608502
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -7,7 +7,8 @@
>  , libglvnd, libunwind
>  , vulkan-loader, glslang
>  , galliumDrivers ? ["auto"]
> -, vulkanDrivers ? ["auto"]
> +# upstream Mesa defaults to only enabling swrast (aka lavapipe) on aarch64 for some reason, so force building the others
> +, vulkanDrivers ? if (stdenv.isLinux && stdenv.isAarch64) then [ "swrast" "broadcom" "freedreno" "panfrost" ] else [ "auto" ]

This actually doesn't work because [the whole list is replaced](https://gitlab.freedesktop.org/mesa/mesa/-/blob/ef168a57b9c87cc3c120e5a750adde582dc2cad1/meson.build#L258-277) if `auto` exists in `vulkan_drivers`.
