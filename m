From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Mesa spring cleaning
Date: Sat, 28 Jan 2023 13:37:34 +0000
Message-ID: <213158.rc1089735138@nixpkgs.nixlore.dev>
In-Reply-To: <213158.rc1089733901@nixpkgs.nixlore.dev>
References: <213158@nixpkgs.nixlore.dev> <213158.rc1089733901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213158#discussion_r1089735138
X-GitHub-Login: K900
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

This is actually an exhaustive list. Literally everything that's currently available in Mesa gets built one way or the other. Probably won't stay that way, but it is at least for now.
