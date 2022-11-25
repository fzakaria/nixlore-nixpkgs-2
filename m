From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Add (aws) s3 as media backend for Mastodon
Date: Fri, 25 Nov 2022 23:26:28 +0000
Message-ID: <202901.rc1032709382@nixpkgs.nixlore.dev>
In-Reply-To: <202901@nixpkgs.nixlore.dev>
References: <202901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202901#discussion_r1032709382
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -494,6 +538,9 @@ in {
> [...]
>          VAPID_PUBLIC_KEY="$(cat ${cfg.vapidPublicKeyFile})"
>          DB_PASS="$(cat ${cfg.database.passwordFile})"
> +      '' + (if cfg.aws.accessKeyID then ''
> +        AWS_SECRET_ACCESS_KEY="$(cat ${cfg.aws.SecretAccessKeyFile})"
> +      '' else "") + ''
>        '' + (if cfg.smtp.authenticate then ''
>          SMTP_PASSWORD="$(cat ${cfg.smtp.passwordFile})"
>        '' else "") + ''

This should use lib.optionalString
