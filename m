From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/bookstack: Improve configuration handling and fix issues
Date: Tue, 11 Jan 2022 18:01:52 +0000
Message-ID: <154564.rc782403341@nixpkgs.nixlore.dev>
In-Reply-To: <154564.rc782229453@nixpkgs.nixlore.dev>
References: <154564@nixpkgs.nixlore.dev> <154564.rc782229453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154564#discussion_r782403341
X-GitHub-Login: talyz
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

While that specific scenario wouldn't work, since only `_secret` attributes are allowed, you're right that it's a bit odd to only make the values default. I'll get rid of the `mkDefault`.

Hm, yeah, that's a good point. I'll make it a submodule instead.
