From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cryptpad: init, cryptpad: init at 2024.6.0
Date: Tue, 29 Aug 2023 19:20:30 +0000
Message-ID: <251687.rc1309260298@nixpkgs.nixlore.dev>
In-Reply-To: <251687.rc1306581684@nixpkgs.nixlore.dev>
References: <251687@nixpkgs.nixlore.dev> <251687.rc1306581684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251687#discussion_r1309260298
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/cryptpad.nix b/nixos/modules/services/web-apps/cryptpad.nix
> @@ -0,0 +1,446 @@
> [...]
> +        }
> +      ];
> +      services.nginx.virtualHosts = mkMerge [
> +        {
> +          ${nginx_main_domain} = {
> +            forceSSL = lib.mkDefault true;
> +            # Probably not wise to automatically enable acme?...
> +            enableACME = lib.mkDefault config.security.acme.acceptTerms;

That sounds good to me: if someone generally accepts ACME's terms, we might as well secure their `cryptpad` install by default.
