From: "mklca" <mklca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/config/swap: improve randomEncrytion
Date: Fri, 05 May 2023 17:54:17 +0000
Message-ID: <230153.rc1186362783@nixpkgs.nixlore.dev>
In-Reply-To: <230153.patch.445d7cae2aeb@nixpkgs.nixlore.dev>
References: <230153@nixpkgs.nixlore.dev> <230153.patch.445d7cae2aeb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230153#discussion_r1186362783
X-GitHub-Login: mklca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/swap.nix b/nixos/modules/config/swap.nix
> @@ -157,11 +185,11 @@ let
> [...]
>  
> -    config = rec {
> +    config = {
>        device = mkIf options.label.isDefined
>          "/dev/disk/by-label/${config.label}";
>        deviceName = lib.replaceStrings ["\\"] [""] (escapeSystemdPath config.device);
> -      realDevice = if config.randomEncryption.enable then "/dev/mapper/${deviceName}" else config.device;
> +      realDevice = if config.randomEncryption.enable then "/dev/mapper/${config.deviceName}" else config.device;

This change allows the user to `mkForce` the value of `deviceName` elsewhere in the configuration rather than binding the value set here.

The rationale for introducing this change is that if one specifies the device by using a path under `/dev/disk/by-id`, `/dev/disk/by-partuuid`, or `/dev/disk/by-partlabel` then the resulting `deviceName` becomes rather unwieldy.
