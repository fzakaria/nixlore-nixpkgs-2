From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/mattermost: add preferNixConfig option, plugin support, and tests
Date: Sat, 03 Jul 2021 20:20:35 +0000
Message-ID: <119200.rc663405014@nixpkgs.nixlore.dev>
In-Reply-To: <119200.rc650486131@nixpkgs.nixlore.dev>
References: <119200@nixpkgs.nixlore.dev> <119200.rc650486131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119200#discussion_r663405014
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mattermost.nix b/nixos/modules/services/web-apps/mattermost.nix
> @@ -6,23 +6,97 @@ let
> [...]
> +        ${postgresPackage}/bin/createdb \
> +          --owner ${escapeShellArg localDatabaseUser} ${escapeShellArg localDatabaseName}
> +      touch ${escapeShellArg "${statePath}/.db-created"}
> +    fi
> +  '';
> +
> +  mattermostPluginDerivations = with pkgs;
> +    if cfg.plugins == null then null

@numinit Do you think you could find some time to clean this up? I would love to see this merged as there seem to be some further efforts to improve this module.
