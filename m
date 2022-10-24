From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coder: fix web frontend building
Date: Mon, 24 Oct 2022 21:55:09 +0000
Message-ID: <197613.rc1003805626@nixpkgs.nixlore.dev>
In-Reply-To: <197613.patch.56ecab709a5a@nixpkgs.nixlore.dev>
References: <197613@nixpkgs.nixlore.dev> <197613.patch.56ecab709a5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197613#discussion_r1003805626
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/coder.nix b/nixos/modules/services/web-apps/coder.nix
> @@ -0,0 +1,165 @@
> [...]
> +
> +    services.nginx = mkIf (cfg.virtualHost != null) {
> +      enable = true;
> +      recommendedProxySettings = true;
> +      virtualHosts.${cfg.virtualHost} = {
> +        locations."/".proxyPass = "http://${cfg.listenAddress}";
> +      };
> +    };

I don't think that we should add a support for Nginx here since it's not exactly required for the service to function. It should be up to the user to decide whether to enable a reverse-proxy or not.
