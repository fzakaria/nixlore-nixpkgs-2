From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cryptpad: init, cryptpad: init at 2024.6.0
Date: Sat, 02 Sep 2023 00:58:45 +0000
Message-ID: <251687.rc1313672059@nixpkgs.nixlore.dev>
In-Reply-To: <251687.rc1306581684@nixpkgs.nixlore.dev>
References: <251687@nixpkgs.nixlore.dev> <251687.rc1306581684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251687#discussion_r1313672059
X-GitHub-Login: martinetd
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

I wanted to avoid making the user write their domain multiple times (once in `cryptpad.config.httpUnsafeOrigin`/`httpSafeOrigin` and once here) -- would it make sense to expose `nginx.virtualhosts.<domain>` as `cryptpad.nginxVhost`/`nginxSandboxVhost` or something similar?
