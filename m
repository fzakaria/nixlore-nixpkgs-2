From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/bookstack: Improve configuration handling and fix issues
Date: Tue, 11 Jan 2022 14:59:00 +0000
Message-ID: <154564.rc782229453@nixpkgs.nixlore.dev>
In-Reply-To: <154564.patch.07b64a2ad725@nixpkgs.nixlore.dev>
References: <154564@nixpkgs.nixlore.dev> <154564.patch.07b64a2ad725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154564#discussion_r782229453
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

if a user sets eg `APP_KEY._file` the `_secret` attr will be lost. is that intentional?

all uses of the `attrsOf (nullOr str)` attr type seem to be for `_secret`, maybe a submodule type with just that one key would be clearer.
