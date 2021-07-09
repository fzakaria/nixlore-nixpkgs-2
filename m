From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/mattermost: add preferNixConfig option, plugin support, and tests
Date: Fri, 09 Jul 2021 02:26:56 +0000
Message-ID: <119200.rc666629092@nixpkgs.nixlore.dev>
In-Reply-To: <119200.rc664704134@nixpkgs.nixlore.dev>
References: <119200@nixpkgs.nixlore.dev> <119200.rc664704134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119200#discussion_r666629092
X-GitHub-Login: numinit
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

Manual plugin installs don't work for plugins that have binaries, since the dynamic linker may not be set properly in them, and we have to run autoPatchelf as part of the derivation build to make them work. That being said, I think there's a way to support both manual and Nix-installed plugins if we symlink in all the plugins when the server starts
