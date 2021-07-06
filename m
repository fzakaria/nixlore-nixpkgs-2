From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/mattermost: add preferNixConfig option, plugin support, and tests
Date: Tue, 06 Jul 2021 15:36:26 +0000
Message-ID: <119200.rc664667850@nixpkgs.nixlore.dev>
In-Reply-To: <119200.rc650486131@nixpkgs.nixlore.dev>
References: <119200@nixpkgs.nixlore.dev> <119200.rc650486131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119200#discussion_r664667850
X-GitHub-Login: numinit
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

Sorry about the delay, life got in the way... pushing these changes, and another change that silences "read only file system" warnings at startup.
