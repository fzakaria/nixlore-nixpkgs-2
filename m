From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add basic phpmyadmin implementation
Date: Sat, 31 Oct 2020 16:07:09 +0000
Message-ID: <100445.rc515511572@nixpkgs.nixlore.dev>
In-Reply-To: <100445.rc515435499@nixpkgs.nixlore.dev>
References: <100445@nixpkgs.nixlore.dev> <100445.rc515435499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100445#discussion_r515511572
X-GitHub-Login: mohe2015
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

I also thought about this and am still not sure about it. There may be usages where you have a lower security instance that is for one specific database (maybe for somebody else to access it) and a higher security instance that is additionally secured with basic authentication that can use a privileged database user. There is also the possibility to add other servers which you may not want on all instances. If you want any of the many settings in https://docs.phpmyadmin.net/en/latest/config.html to be different you need two instances.
Also it seems that you can [indeed](https://docs.phpmyadmin.net/en/latest/config.html#cfg_Servers_AllowDeny_rules) specify which user can connect.

So I personally would keep this although I didn't use multiple instances yet and also didn't really configure phpmyadmin to other settings than the default.
