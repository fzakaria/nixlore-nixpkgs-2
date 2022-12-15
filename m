From: "robryk" <robryk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Thu, 15 Dec 2022 13:23:21 +0000
Message-ID: <192285.rc1049635190@nixpkgs.nixlore.dev>
In-Reply-To: <192285.rc1048886239@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev> <192285.rc1048886239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#discussion_r1049635190
X-GitHub-Login: robryk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/akkoma.nix b/nixos/modules/services/web-apps/akkoma.nix
> @@ -0,0 +1,1029 @@
> [...]
> +      ${optionalString (pgpass != null) ''
> +        cat ${escapeShellArg pgpass} >"$pgpass"
> +        replace-secret ${escapeShellArgs [
> +          (sha256 cfg.initDb.password._secret) cfg.initDb.password._secret ]} "$pgpass"
> +        export PGPASSFILE="$pgpass"
> +      ''}
> +
> +      cat ${escapeShellArg setupSql} >"$setupSql"

Nit: it might be useful to rename it to something like ensureDbSetUpSql, so that it's obvious to future editors that it's supposed to be idempotent and able to bring old versions up to date (and commenting on that wouldn't hurt either).
