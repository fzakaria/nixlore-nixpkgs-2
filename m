From: "bb2020" <bb2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/udisks2: add option mountOnMedia
Date: Sun, 02 Jan 2022 13:12:07 +0000
Message-ID: <153098.rc777209253@nixpkgs.nixlore.dev>
In-Reply-To: <153098.rc777202573@nixpkgs.nixlore.dev>
References: <153098@nixpkgs.nixlore.dev> <153098.rc777202573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153098#discussion_r777209253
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

`udisksctl unmount` cleans itself, but calling poweroff/reboot etc. without calling `udisksctl` leads to stale folders.
