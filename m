From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add boot.initrd.unl0kr
Date: Mon, 27 Feb 2023 20:35:47 +0000
Message-ID: <218441.rc1119282063@nixpkgs.nixlore.dev>
In-Reply-To: <218441.rc1118088387@nixpkgs.nixlore.dev>
References: <218441@nixpkgs.nixlore.dev> <218441.rc1118088387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218441#discussion_r1119282063
X-GitHub-Login: samueldr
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

Needed by libinput [assuming libinput here too] to distinguish between device types

Ref: https://github.com/NixOS/mobile-nixos/commit/9ab16a6c6669eaa3652831ac9000495156b6a49a

`60-persistent-input.rules` may not be needed, but the others [delegate to hwdb knowledge](https://github.com/systemd/systemd/blob/41aca66ba4f3a72ad709ef27e334392ef177450c/rules.d/60-input-id.rules) AFAIUI to add misc. props to devices that libinput will use.
