From: "bb2020" <bb2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/udisks2: add option mountOnMedia
Date: Thu, 19 May 2022 13:06:35 +0000
Message-ID: <153098.rc877031734@nixpkgs.nixlore.dev>
In-Reply-To: <153098.rc777202573@nixpkgs.nixlore.dev>
References: <153098@nixpkgs.nixlore.dev> <153098.rc777202573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153098#discussion_r877031734
X-GitHub-Login: bb2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/udisks2.nix b/nixos/modules/services/hardware/udisks2.nix
> @@ -21,23 +23,43 @@ with lib;
> [...]
>  
>      environment.systemPackages = [ pkgs.udisks2 ];
>  
>      services.dbus.packages = [ pkgs.udisks2 ];
>  
> -    systemd.tmpfiles.rules = [ "d /var/lib/udisks2 0755 root root -" ];
> +    systemd.tmpfiles.rules = [ "d /var/lib/udisks2 0755 root root -" ]
> +      ++ optional cfg.mountAtMedia "D! /media 0755 root root - ";

Ubuntu also encourages this here: https://sites.google.com/site/installationubuntu/home/ubuntu-20-04/change-mountpoint-of-usb-drives

When a mount point is created under `/run/media/$USER`, it is only accessible to that user. This is burden for a, lets say,  media center PC where multiple users would like to access the mount point.
