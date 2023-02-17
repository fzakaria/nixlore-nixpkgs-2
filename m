From: "fleaz" <fleaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: gotosocial: init at 0.7.0
Date: Fri, 17 Feb 2023 10:29:17 +0000
Message-ID: <202110.rc1109590871@nixpkgs.nixlore.dev>
In-Reply-To: <202110.patch.aba58834e329@nixpkgs.nixlore.dev>
References: <202110@nixpkgs.nixlore.dev> <202110.patch.aba58834e329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202110#discussion_r1109590871
X-GitHub-Login: fleaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/gotosocial.nix b/nixos/modules/services/web-apps/gotosocial.nix
> @@ -0,0 +1,236 @@
> [...]
> +
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    assertions = [
> +      {
> +        assertion = databaseActuallyCreateLocally -> (cfg.user == cfg.database.user);
> +        message = ''For local automatic database provisioning (services.mastodon.database.createLocally == true) with peer authentication (services.mastodon.database.host == "/run/postgresql") to work services.mastodon.user and services.mastodon.database.user must be identical.'';

The usage of `mastodon` here looks like a copy/paste error and should probably be `gotosocial` I guess?
