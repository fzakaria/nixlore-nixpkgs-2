From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mastodon: fix init db on remote postgresql
Date: Tue, 22 Nov 2022 18:29:12 +0000
Message-ID: <117126.rc1029693144@nixpkgs.nixlore.dev>
In-Reply-To: <117126.patch.8e14bf10c2a6@nixpkgs.nixlore.dev>
References: <117126@nixpkgs.nixlore.dev> <117126.patch.8e14bf10c2a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117126#discussion_r1029693144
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

There are other ways of authenticating against a remote PostgreSQL instance, e.g. via TLS client certificates. This assertion would break such a setup.
