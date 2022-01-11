From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/bookstack: Improve configuration handling and fix issues
Date: Tue, 11 Jan 2022 19:03:51 +0000
Message-ID: <154564.rc782446267@nixpkgs.nixlore.dev>
In-Reply-To: <154564.rc782229453@nixpkgs.nixlore.dev>
References: <154564@nixpkgs.nixlore.dev> <154564.rc782229453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154564#discussion_r782446267
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/bookstack.nix b/nixos/modules/services/web-apps/bookstack.nix
> @@ -228,6 +276,30 @@ in {
>        }
>      ];
>  
> +    services.bookstack.config = lib.mapAttrs (_: lib.mkDefault) {
> +      APP_KEY._secret = cfg.appKeyFile;

yup, looks good :)
