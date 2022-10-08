From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/please: init module
Date: Sat, 08 Oct 2022 23:37:58 +0000
Message-ID: <192671.rc990708634@nixpkgs.nixlore.dev>
In-Reply-To: <192671.patch.159d64a73ab5@nixpkgs.nixlore.dev>
References: <192671@nixpkgs.nixlore.dev> <192671.patch.159d64a73ab5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192671#discussion_r990708634
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/please.nix b/nixos/modules/security/please.nix
> @@ -0,0 +1,119 @@
> [...]
> +          inherit owner group setuid;
> +        };
> +      };
> +
> +    environment = {
> +      systemPackages = [ cfg.package ];
> +
> +      etc."please.ini" = {

At some point, we'll also want to check the validity of this file at build time, like I did with `doas` (maybe `sudo` does the same, but I don't play with that module much). However, this is currently blocked on https://github.com/edneville/please/issues/4 (it's not currently possible to check the validity of the config file without `please` being setuid).
