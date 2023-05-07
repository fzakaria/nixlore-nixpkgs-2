From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] initrd: Include hostname in udhcpc DHCP options
Date: Sun, 07 May 2023 14:59:09 +0000
Message-ID: <229488.rc1186868022@nixpkgs.nixlore.dev>
In-Reply-To: <229488.rc1186867851@nixpkgs.nixlore.dev>
References: <229488@nixpkgs.nixlore.dev> <229488.rc1186867851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229488#discussion_r1186868022
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/initrd-network.nix b/nixos/modules/system/boot/initrd-network.nix
> @@ -39,6 +39,9 @@ let
>        fi
>      '';
>  
> +  udhcpcHostnameArg = if cfg.udhcpc.hostName != ""
> +                        then  "-x hostname:${config.networking.hostName}"
> +                        else "";

Also this should probably be rather a default or apply option.
