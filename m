From: "robryk" <robryk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Wed, 14 Dec 2022 19:36:33 +0000
Message-ID: <192285.rc1048886239@nixpkgs.nixlore.dev>
In-Reply-To: <192285.patch.2490ee906edf@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev> <192285.patch.2490ee906edf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#discussion_r1048886239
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

Do I understand correctly that the intent is for `setupSql` to be idempotent and, if e.g. akkoma starts to require one more extension to be enabled on its DB, to have `setupSql` do that part of migration?
