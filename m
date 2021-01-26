From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pomerium: init at 0.13.3
Date: Tue, 26 Jan 2021 08:57:22 +0000
Message-ID: <108745.rc564344804@nixpkgs.nixlore.dev>
In-Reply-To: <108745.patch.309e836c3348@nixpkgs.nixlore.dev>
References: <108745@nixpkgs.nixlore.dev> <108745.patch.309e836c3348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108745#discussion_r564344804
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/pomerium.nix b/nixos/modules/services/web-servers/pomerium.nix
> @@ -0,0 +1,131 @@
> [...]
> +        LoadCredential = optionals (cfg.useACMEHost != null) [
> +          "fullchain.pem:/var/lib/acme/${cfg.useACMEHost}/fullchain.pem"
> +          "key.pem:/var/lib/acme/${cfg.useACMEHost}/key.pem"
> +        ];
> +      };
> +    };
> +
> +    # postRun hooks on cert renew can't be used to restart Nginx since renewal

Says "Nginx" here ;)
