From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/keycloak: Add systemd startup notification
Date: Wed, 15 May 2024 20:42:51 +0000
Message-ID: <250638.rc1602229087@nixpkgs.nixlore.dev>
In-Reply-To: <250638.patch.b45bb628ea3e@nixpkgs.nixlore.dev>
References: <250638@nixpkgs.nixlore.dev> <250638.patch.b45bb628ea3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250638#discussion_r1602229087
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/oauth2-proxy.nix b/nixos/modules/services/security/oauth2-proxy.nix
> @@ -577,20 +577,24 @@ in
> [...]
> +      let needsKeycloak = lib.elem cfg.provider ["keycloak" "keycloak-oidc"]
> +                          && config.services.keycloak.enable;
> +      in {
> +        description = "OAuth2 Proxy";
> +        path = [ cfg.package ];
> +        wantedBy = [ "multi-user.target" ];
> +        wants = lib.mkMerge [["network-online.target"]
> +                             (lib.mkIf needsKeycloak ["keycloak.service"])];

i found that it is legal to use `++ lib.optionals needsKeycloak ["keycloak.service"]` here since it's a leaf of the tree. the place you need the fancy things is if you want to optionally define an attribute at all, like below, or if you want to do likewise for a bunch of attrs.

committed this change.
