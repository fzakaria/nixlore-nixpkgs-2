From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] initrd: Include hostname in udhcpc DHCP options
Date: Sat, 06 May 2023 17:59:00 +0000
Message-ID: <229488.rc1186727836@nixpkgs.nixlore.dev>
In-Reply-To: <229488.patch.a390e6143713@nixpkgs.nixlore.dev>
References: <229488@nixpkgs.nixlore.dev> <229488.patch.a390e6143713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229488#discussion_r1186727836
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/initrd-network.nix b/nixos/modules/system/boot/initrd-network.nix
> @@ -39,6 +39,9 @@ let
>        fi
>      '';
>  
> +  udhcpcHostnameArg = if cfg.udhcpc.hostName != ""

I would be more in favor of a `list`-style `extraArgs` or `settings` and having the hostname option write into it.
