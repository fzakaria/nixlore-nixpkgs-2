From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mastodon: fix init db on remote postgresql
Date: Mon, 05 Dec 2022 20:44:16 +0000
Message-ID: <117126.rc1040077389@nixpkgs.nixlore.dev>
In-Reply-To: <117126.rc1029693144@nixpkgs.nixlore.dev>
References: <117126@nixpkgs.nixlore.dev> <117126.rc1029693144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117126#discussion_r1040077389
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -465,7 +474,39 @@ in {
> [...]
> +        assertion = !databaseActuallyCreateLocally -> (cfg.database.host != "/run/postgresql");
> +        message = ''
> +          <option>services.mastodon.database.host</option> needs to be set if
> +            <option>services.mastodon.database.createLocally</option> is not enabled.
> +        '';
> +      }
> +      {
> +        assertion = !databaseActuallyCreateLocally -> (cfg.database.passwordFile != null);

Yeah it's a bit more complicated to configure, On my services I do it via `services.postgresql.authentication`. Also the PostgreSQL instance doesn't necessarily run NixOS at all. I still think that this assertion assumes too much.
