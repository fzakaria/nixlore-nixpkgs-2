From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mastodon: fix init db on remote postgresql
Date: Mon, 05 Dec 2022 21:34:12 +0000
Message-ID: <117126.rc1040118715@nixpkgs.nixlore.dev>
In-Reply-To: <117126.patch.8e14bf10c2a6@nixpkgs.nixlore.dev>
References: <117126@nixpkgs.nixlore.dev> <117126.patch.8e14bf10c2a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117126#discussion_r1040118715
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -512,7 +537,9 @@ in {
> [...]
>          VAPID_PRIVATE_KEY="$(cat ${cfg.vapidPrivateKeyFile})"
>          VAPID_PUBLIC_KEY="$(cat ${cfg.vapidPublicKeyFile})"
> +      '' + (if cfg.database.passwordFile != null then ''
>          DB_PASS="$(cat ${cfg.database.passwordFile})"
> +      '' else "") + ''
>        '' + (if cfg.smtp.authenticate then ''
>          SMTP_PASSWORD="$(cat ${cfg.smtp.passwordFile})"
>        '' else "") + ''

We should use lib.optionalString
