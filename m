From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add basic phpmyadmin implementation
Date: Sat, 31 Oct 2020 00:50:38 +0000
Message-ID: <100445.rc515435499@nixpkgs.nixlore.dev>
In-Reply-To: <100445.patch.4bbb2468870b@nixpkgs.nixlore.dev>
References: <100445@nixpkgs.nixlore.dev> <100445.patch.4bbb2468870b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100445#discussion_r515435499
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/phpmyadmin.nix b/nixos/modules/services/web-apps/phpmyadmin.nix
> @@ -0,0 +1,171 @@
> [...]
> +# heavily inspired by nixos/modules/services/web-apps/wordpress.nix
> +
> +let
> +  inherit (lib) mkDefault mkEnableOption mkForce mkIf mkMerge mkOption types;
> +  inherit (lib) any attrValues concatMapStringsSep flatten literalExample;
> +  inherit (lib) mapAttrs mapAttrs' mapAttrsToList nameValuePair optional optionalAttrs optionalString;
> +
> +  eachInstance = config.services.phpmyadmin;

Having multiple instances really complicates this module. I just want to confirm the added complexity is "worth it" to you. Given that the username can't be specified I'm not really sure what value this adds.
