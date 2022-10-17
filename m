From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add cachix watch-store service
Date: Mon, 17 Oct 2022 13:28:00 +0000
Message-ID: <196417.rc997062009@nixpkgs.nixlore.dev>
In-Reply-To: <196417.patch.dc529302fecd@nixpkgs.nixlore.dev>
References: <196417@nixpkgs.nixlore.dev> <196417.patch.dc529302fecd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196417#discussion_r997062009
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/cachix-watch-store.nix b/nixos/modules/services/system/cachix-watch-store.nix
> @@ -0,0 +1,77 @@
> [...]
> +    };
> +
> +    configFile = mkOption {
> +      type = types.path;
> +      description = lib.mdDoc ''
> +        Required file that needs to contain the cachix configuration.
> +      '';
> +    };

Is there anything interesting in the configFile, aside from the cachix token? Otherwise it might be best just to set the CACHIX_AUTH_TOKEN as an env var.
