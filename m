From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: add configureRedis option; nixos/nextcloud-notify_push: add bendDomainToLocalhost
Date: Sat, 01 Apr 2023 21:08:17 +0000
Message-ID: <224274.rc1155175861@nixpkgs.nixlore.dev>
In-Reply-To: <224274.patch.da15c5054e9d@nixpkgs.nixlore.dev>
References: <224274@nixpkgs.nixlore.dev> <224274.patch.da15c5054e9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224274#discussion_r1155175861
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud-notify_push.nix b/nixos/modules/services/web-apps/nextcloud-notify_push.nix
> @@ -25,6 +26,28 @@ in
> [...]
> +      description = lib.mdDoc ''
> +        Wether to add an entry to `/etc/hosts` for the configured nextcloud domain to point to `localhost` and add `localhost `to nextcloud's `trusted_proxies` config option.
> +
> +        This is useful when nextcloud's domain is not a static IP address and when the reverse proxy cannot be bypassed because the backend connection is done via unix socket.
> +      '';
> +    };
> +
> +    configureRedis = lib.mkOption {

I think this makes more sense as an option of the nextcloud module.
