From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/netbird-server: init module
Date: Fri, 29 Mar 2024 12:40:40 +0000
Message-ID: <247118.rc1544463758@nixpkgs.nixlore.dev>
In-Reply-To: <247118.patch.6d91c95fce27@nixpkgs.nixlore.dev>
References: <247118@nixpkgs.nixlore.dev> <247118.patch.6d91c95fce27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247118#discussion_r1544463758
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird/dashboard.nix b/nixos/modules/services/networking/netbird/dashboard.nix
> @@ -0,0 +1,175 @@
> [...]
> +        NETBIRD_MGMT_API_ENDPOINT = cfg.managementServer;
> +        NETBIRD_MGMT_GRPC_API_ENDPOINT = cfg.managementServer;
> +      }
> +      // (mapAttrs (_: mkDefault) {
> +        # Those values have to be easily overridable
> +        AUTH_AUDIENCE = "netbird"; # must be set for your devices to be able to log in
> +        AUTH_CLIENT_ID = "netbird";
> +        AUTH_SUPPORTED_SCOPES = "openid profile email offline_access api";

I think we should only set `openid profile email` as those are the only ones that are required by the openid standard and by netbird as well. `offline_access api` are only used by, I think, keycloak and not required.
