From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wordpress: allow updating builtin themes and plugins
Date: Fri, 20 May 2022 09:06:04 +0000
Message-ID: <135966.rc877915548@nixpkgs.nixlore.dev>
In-Reply-To: <135966.rc877503545@nixpkgs.nixlore.dev>
References: <135966@nixpkgs.nixlore.dev> <135966.rc877503545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135966#discussion_r877915548
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/wordpress.nix b/nixos/modules/services/web-apps/wordpress.nix
> @@ -298,6 +340,8 @@ in
>            message = ''services.wordpress.sites."${hostName}".database.passwordFile cannot be specified if services.wordpress.sites."${hostName}".database.createLocally is set to true.'';
>          }) eachSite);
>  
> +    warnings = mapAttrsToList (hostName: _: ''services.wordpress."${hostName}".plugins is deprecated and replaced by pkgs.wordpress.override { wpPlugins = [ ... ]; }. More info in the option documentation.'') (filterAttrs (n: v: v.plugins != []) eachSite)

I don't necessarily think that using overrides is the better approach. This is mostly to make it possible to migrate themes and plugins from the $name-$version directory name to the $name directory name. This needs to be done as you loose settings on update for some themes+plugins with the old naming scheme. Before this I had a PR that did this based on `stateVersion` but it seemed like this would be too breaking as you couldn't migrate step by step. By doing it like this there should be no risk for breakage for existing packages.
