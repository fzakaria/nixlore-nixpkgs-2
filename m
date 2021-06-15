From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Init vikunja package and module
Date: Tue, 15 Jun 2021 00:17:32 +0000
Message-ID: <126531.rc651359447@nixpkgs.nixlore.dev>
In-Reply-To: <126531.patch.08ea63831aba@nixpkgs.nixlore.dev>
References: <126531@nixpkgs.nixlore.dev> <126531.patch.08ea63831aba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126531#discussion_r651359447
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/vikunja.nix b/nixos/modules/services/web-apps/vikunja.nix
> @@ -0,0 +1,235 @@
> [...]
> +let
> +  cfg = config.services.vikunja;
> +  configFile = pkgs.writeText "config.json" (
> +    builtins.toJSON (
> +      cfg.config // cfg.extraConfig // {
> +        service.frontendurl = "${cfg.frontendScheme}://${cfg.frontendHostname}";
> +        }
> +   ));

Note that **everything** under `services.vikunja.config` is written to this `json` file, including unwanted NixOS specific options like`database.createLocally`.
