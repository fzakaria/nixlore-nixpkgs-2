From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Thu, 15 Dec 2022 11:20:20 +0000
Message-ID: <192285.rc1049519766@nixpkgs.nixlore.dev>
In-Reply-To: <192285.rc1045148983@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev> <192285.rc1045148983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#discussion_r1049519766
X-GitHub-Login: illdefined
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

The issues are missing support for:

- Remote database servers,
- user authentication credentials,
- specification of database encoding and locale (collation & character types), and
- database extensions.
