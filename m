From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] feat: add support for the RaspberryPi CM4
Date: Wed, 27 Apr 2022 01:56:44 +0000
Message-ID: <170528.rc859308457@nixpkgs.nixlore.dev>
In-Reply-To: <170528.patch.80d4480778f5@nixpkgs.nixlore.dev>
References: <170528@nixpkgs.nixlore.dev> <170528.patch.80d4480778f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170528#discussion_r859308457
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/sd-card/sd-image-aarch64.nix b/nixos/modules/installer/sd-card/sd-image-aarch64.nix
> @@ -39,6 +39,17 @@
>          # Supported in newer board revisions
>          arm_boost=1
>  
> +        [cm4]
> +        kernel=u-boot-rpi4.bin
> +        enable_gic=1
> +        armstub=armstub8-gic.bin
> +        disable_overscan=1

I'm feeling a bit lazy, and always have trouble finding the section on the vendor's website.

Wouldn't leaving those four options out end-up using the values in the `[pi4]` section? If it's needed, no problem. (You'll need the `[cm4]` section for `otg_mode=1`...)
