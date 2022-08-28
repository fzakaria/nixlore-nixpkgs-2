From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wordpress: allow updating builtin themes and plugins
Date: Sun, 28 Aug 2022 23:55:45 +0000
Message-ID: <135966.rc956801479@nixpkgs.nixlore.dev>
In-Reply-To: <135966.rc877503545@nixpkgs.nixlore.dev>
References: <135966@nixpkgs.nixlore.dev> <135966.rc877503545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135966#discussion_r956801479
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/wordpress.nix b/nixos/modules/services/web-apps/wordpress.nix
> @@ -298,6 +340,8 @@ in
>            message = ''services.wordpress.sites."${hostName}".database.passwordFile cannot be specified if services.wordpress.sites."${hostName}".database.createLocally is set to true.'';
>          }) eachSite);
>  
> +    warnings = mapAttrsToList (hostName: _: ''services.wordpress."${hostName}".plugins is deprecated and replaced by pkgs.wordpress.override { wpPlugins = [ ... ]; }. More info in the option documentation.'') (filterAttrs (n: v: v.plugins != []) eachSite)

Overriding the package can be done through the module system, which would make the options more discoverable.
