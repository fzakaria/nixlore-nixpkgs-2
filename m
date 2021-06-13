From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/mattermost: add preferNixConfig option, plugin support, and tests
Date: Sun, 13 Jun 2021 07:53:59 +0000
Message-ID: <119200.rc650486131@nixpkgs.nixlore.dev>
In-Reply-To: <119200.patch.ed433842ae4d@nixpkgs.nixlore.dev>
References: <119200@nixpkgs.nixlore.dev> <119200.patch.ed433842ae4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119200#discussion_r650486131
X-GitHub-Login: happysalada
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

how about making cfg.plugins default to an empty list so that you can get rid of the if condition all together?
