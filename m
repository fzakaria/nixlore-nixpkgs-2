From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cryptpad: init, cryptpad: init at 2024.6.0
Date: Thu, 31 Aug 2023 11:25:59 +0000
Message-ID: <251687.rc1311487507@nixpkgs.nixlore.dev>
In-Reply-To: <251687.rc1310593965@nixpkgs.nixlore.dev>
References: <251687@nixpkgs.nixlore.dev> <251687.rc1310593965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251687#discussion_r1311487507
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/cryptpad.nix b/nixos/modules/services/web-apps/cryptpad.nix
> @@ -0,0 +1,447 @@
> [...]
> +          message = "services.cryptpad.config.httpSafeOrigin must start with https:// (or be unset)";
> +        }
> +      ];
> +      services.nginx.virtualHosts = mkMerge [
> +        {
> +          ${nginx_main_domain} = {
> +            forceSSL = lib.mkDefault true;
> +            # Probably not wise to automatically enable acme?...

Was more of a reminder to have the discussion I started below, removing it.
