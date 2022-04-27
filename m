From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] feat: add support for the RaspberryPi CM4
Date: Wed, 27 Apr 2022 01:57:14 +0000
Message-ID: <170528.rc859308623@nixpkgs.nixlore.dev>
In-Reply-To: <170528.patch.80d4480778f5@nixpkgs.nixlore.dev>
References: <170528@nixpkgs.nixlore.dev> <170528.patch.80d4480778f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170528#discussion_r859308623
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/sd-card/sd-image-aarch64.nix b/nixos/modules/installer/sd-card/sd-image-aarch64.nix
> @@ -39,6 +39,17 @@
> [...]
> +        enable_gic=1
> +        armstub=armstub8-gic.bin
> +        disable_overscan=1
> +
> +        # Enable host mode on the 2711 built-in XHCI USB controller.
> +        # This line should be removed if the legacy DWC2 controller is required
> +        # (e.g. for USB device mode) or if USB support is not required.
> +        otg_mode=1

This might be problematic, depending on the CM4 usage. Is it a good idea to outright apply this?
