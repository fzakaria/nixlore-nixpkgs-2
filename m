From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/webhook: init
Date: Tue, 28 Dec 2021 14:26:59 +0000
Message-ID: <152333.rc775933032@nixpkgs.nixlore.dev>
In-Reply-To: <152333.rc775925318@nixpkgs.nixlore.dev>
References: <152333@nixpkgs.nixlore.dev> <152333.rc775925318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152333#discussion_r775933032
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/webhook.nix b/nixos/modules/services/web-servers/webhook.nix
> @@ -0,0 +1,91 @@
> [...]
> +        '';
> +      };
> +    };
> +
> +    users = {
> +      users = mkIf (cfg.user == null) {
> +        webhook.isSystemUser = true;
> +        inherit group;

@aanderse kinda told them not to (https://github.com/NixOS/nixpkgs/pull/152333#discussion_r775498817) from having seen many a module do the opposite too, but on second thought it *is* much better to always have strings in these attributes for interpolation into other parts of a config :thinking: perhaps those other modules that use `null` for a default should be changed.
