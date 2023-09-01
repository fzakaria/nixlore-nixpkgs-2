From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cryptpad: init, cryptpad: init at 2024.6.0
Date: Fri, 01 Sep 2023 22:43:07 +0000
Message-ID: <251687.rc1313608191@nixpkgs.nixlore.dev>
In-Reply-To: <251687.rc1306581684@nixpkgs.nixlore.dev>
References: <251687@nixpkgs.nixlore.dev> <251687.rc1306581684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251687#discussion_r1313608191
X-GitHub-Login: RaitoBezarius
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

Not really, no, I'm not aware of module doing this by default, some people may accept terms and did not set the DNS record yet, so please, just let the user enable ACME explicitly.
