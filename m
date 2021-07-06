From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/mattermost: add preferNixConfig option, plugin support, and tests
Date: Tue, 06 Jul 2021 16:23:13 +0000
Message-ID: <119200.rc664704134@nixpkgs.nixlore.dev>
In-Reply-To: <119200.patch.ed433842ae4d@nixpkgs.nixlore.dev>
References: <119200@nixpkgs.nixlore.dev> <119200.patch.ed433842ae4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119200#discussion_r664704134
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mattermost.nix b/nixos/modules/services/web-apps/mattermost.nix
> @@ -44,7 +43,7 @@ let
>      }) cfg.plugins;
>  
>    mattermostPlugins = with pkgs;
> -    if mattermostPluginDerivations == null then null
> +    if mattermostPluginDerivations == [] then null

Didn't test it but could this condition not be removed? (At the cost of building a probably empty derivation). Or does this not allow manual plugin install or something else then?
