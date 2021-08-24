From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [WIP]: initrd: Use systemd
Date: Tue, 24 Aug 2021 09:18:09 +0000
Message-ID: <120015.rc694672704@nixpkgs.nixlore.dev>
In-Reply-To: <120015.patch.78d09d5d9eea@nixpkgs.nixlore.dev>
References: <120015@nixpkgs.nixlore.dev> <120015.patch.78d09d5d9eea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120015#discussion_r694672704
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
> @@ -30,20 +30,34 @@ let
> [...]
> +    systemdPackages = config.boot.initrd.systemd.packages;
>    };
>  
>    fstab = pkgs.writeText "fstab" (lib.concatMapStringsSep "\n"
>      ({ fsType, mountPoint, device, options, ... }:
>        "${device} /sysroot${mountPoint} ${fsType} ${lib.concatStringsSep "," options}") fileSystems);
>  
> +  groups = [

What is the source of this list? When do we add groups here? Is that the list of groups that systemd somewhere specifies?
