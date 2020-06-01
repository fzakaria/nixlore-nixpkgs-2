From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/system/boot/networkd: enable socket activation
Date: Mon, 01 Jun 2020 21:48:21 +0000
Message-ID: <89064.rc433508726@nixpkgs.nixlore.dev>
In-Reply-To: <89064.rc431693297@nixpkgs.nixlore.dev>
References: <89064@nixpkgs.nixlore.dev> <89064.rc431693297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89064#discussion_r433508726
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -1192,6 +1193,10 @@ in
>          after = [ "systemd-udev-settle.service" ];
>        };
>  
> +      systemd.sockets.systemd-networkd = {
> +        wantedBy = [ "sockets.target" ];
> +      };
> +

As per https://github.com/NixOS/nixpkgs/pull/89064#issuecomment-636753727, let's do this in #88158.
