From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/udisks2: add option mountOnMedia
Date: Sun, 02 Jan 2022 12:05:19 +0000
Message-ID: <153098.rc777201977@nixpkgs.nixlore.dev>
In-Reply-To: <153098.patch.61219651fe0c@nixpkgs.nixlore.dev>
References: <153098@nixpkgs.nixlore.dev> <153098.patch.61219651fe0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153098#discussion_r777201977
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/udisks2.nix b/nixos/modules/services/hardware/udisks2.nix
> @@ -21,23 +23,43 @@ with lib;
> [...]
> -    systemd.tmpfiles.rules = [ "d /var/lib/udisks2 0755 root root -" ];
> +    systemd.tmpfiles.rules = [ "d /var/lib/udisks2 0755 root root -" ]
> +      ++ optional cfg.mountAtMedia "D! /media 0755 root root - ";
>  
>      services.udev.packages = [ pkgs.udisks2 ];
>  
> +    services.udev.extraRules = optionalString cfg.mountAtMedia ''
> +      ENV{ID_FS_USAGE}=="filesystem", ENV{UDISKS_FILESYSTEM_SHARED}="1"

Why not also `other|crypto` like in the Arch wiki?
