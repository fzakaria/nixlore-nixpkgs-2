From: "robryk" <robryk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Sat, 10 Dec 2022 23:29:16 +0000
Message-ID: <192285.rc1045148983@nixpkgs.nixlore.dev>
In-Reply-To: <192285.patch.2490ee906edf@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev> <192285.patch.2490ee906edf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#discussion_r1045148983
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

Could we use `postgresql.ensure{Users,Databases}` instead? Or is that infeasible because the database could be remote?
