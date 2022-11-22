From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mastodon: fix init db on remote postgresql
Date: Tue, 22 Nov 2022 18:57:43 +0000
Message-ID: <117126.rc1029718697@nixpkgs.nixlore.dev>
In-Reply-To: <117126.patch.8e14bf10c2a6@nixpkgs.nixlore.dev>
References: <117126@nixpkgs.nixlore.dev> <117126.patch.8e14bf10c2a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117126#discussion_r1029718697
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -465,7 +474,39 @@ in {
> [...]
> +        assertion = !databaseActuallyCreateLocally -> (cfg.database.passwordFile != null);
> +        message = ''
> +          <option>services.mastodon.database.passwordFile</option> needs to be set if
> +            <option>services.mastodon.database.createLocally</option> is not enabled.
> +        '';
> +      }
> +      {
> +        assertion = cfg.smtp.authenticate -> (cfg.smtp.user != null);

Also smtp related?
