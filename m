From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add boot.initrd.unl0kr
Date: Sun, 30 Jul 2023 06:08:03 +0000
Message-ID: <218441.rc1278515845@nixpkgs.nixlore.dev>
In-Reply-To: <218441.rc1118088387@nixpkgs.nixlore.dev>
References: <218441@nixpkgs.nixlore.dev> <218441.rc1118088387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218441#discussion_r1278515845
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/udev.nix b/nixos/modules/services/hardware/udev.nix
> @@ -10,7 +10,7 @@ let
>  
>    initrdUdevRules = pkgs.runCommand "initrd-udev-rules" {} ''
>      mkdir -p $out/etc/udev/rules.d
> -    for f in 60-cdrom_id 60-persistent-storage 75-net-description 80-drivers 80-net-setup-link; do
> +    for f in 60-cdrom_id 60-input-id 60-persistent-storage 70-touchpad 75-net-description 80-drivers 80-net-setup-link; do

I've left these out for now, since they're not needed for the test passing. If/when we find hardware that needs this, we can add. For now, it'd be good to get this module in, even if it doesn't have full hardware support.
