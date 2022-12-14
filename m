From: "robryk" <robryk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Wed, 14 Dec 2022 19:32:08 +0000
Message-ID: <192285.rc1048882575@nixpkgs.nixlore.dev>
In-Reply-To: <192285.rc1045148983@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev> <192285.rc1045148983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#discussion_r1048882575
X-GitHub-Login: robryk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/akkoma.nix b/nixos/modules/services/web-apps/akkoma.nix
> @@ -0,0 +1,1031 @@
> [...]
> +
> +      cat ${escapeShellArg setupSql} >"$setupSql"
> +      ${optionalString (db ? password) ''
> +        replace-secret ${escapeShellArgs [
> +         (sha256 db.password._secret) db.password._secret ]} "$setupSql"
> +      ''}
> +
> +      # Create role if non‐existent

Do I get it right that the problems with `ensureDatabases` are:
 - the case of using remote postgresql,
 -  lack of ability to specify anything but the name (not even the DB owner)?

I would appreciate knowing whether there are any additional issues (and do agree that it won't work simply for the two afore-mentioned ones).
