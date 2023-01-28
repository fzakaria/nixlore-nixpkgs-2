From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Mesa spring cleaning
Date: Sat, 28 Jan 2023 13:32:30 +0000
Message-ID: <213158.rc1089733901@nixpkgs.nixlore.dev>
In-Reply-To: <213158.patch.c304f2646c98@nixpkgs.nixlore.dev>
References: <213158@nixpkgs.nixlore.dev> <213158.patch.c304f2646c98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213158#discussion_r1089733901
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -6,9 +6,52 @@
> [...]
> +      "lima" # ARM Mali 4xx
> +      "panfrost" # ARM Mali Midgard and up (T/G series)
> +      "tegra" # Nvidia Tegra SoCs
> +      "v3d" # Broadcom VC5 (Raspberry Pi 4)
> +      "vc4" # Broadcom VC4 (Raspberry Pi 0-3)
> +    ] ++ lib.optionals stdenv.isx86_64 [
> +      "crocus" # Intel legacy, x86_64 only
> +    ]

~If we're doing this, can we please take non-x86_64, non-aarch64 platforms into account by at least copying the defaults from mesa's meson.build?~ actually never mind, looks like those platforms don't have any exclusive drivers
