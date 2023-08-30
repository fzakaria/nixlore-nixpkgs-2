From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cryptpad: init, cryptpad: init at 2024.6.0
Date: Wed, 30 Aug 2023 17:16:54 +0000
Message-ID: <251687.rc1310593965@nixpkgs.nixlore.dev>
In-Reply-To: <251687.patch.7c448e8d44ce@nixpkgs.nixlore.dev>
References: <251687@nixpkgs.nixlore.dev> <251687.patch.7c448e8d44ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251687#discussion_r1310593965
X-GitHub-Login: Pamplemousse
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

Not sure what this comment documents.
