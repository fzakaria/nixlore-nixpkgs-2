From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-stage-1: Get rid of random-seed
Date: Sun, 24 Apr 2022 15:55:46 +0000
Message-ID: <170099.rc857146590@nixpkgs.nixlore.dev>
In-Reply-To: <170099.patch.45494fab688f@nixpkgs.nixlore.dev>
References: <170099@nixpkgs.nixlore.dev> <170099.patch.45494fab688f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170099#discussion_r857146590
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
> @@ -508,5 +506,9 @@ in {
>  
>      boot.kernelParams = lib.mkIf (config.boot.resumeDevice != "") [ "resume=${config.boot.resumeDevice}" ];
>  
> +    system.requiredKernelConfig = with config.lib.kernelConfig; [
> +      (isYes "TMPFS")
> +      (isYes "BLK_DEV_INITRD")
> +    ];

Is this a result of not having `systemd-random-seed` in the initrd? :thinking:
