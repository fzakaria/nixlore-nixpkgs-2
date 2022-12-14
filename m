From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Wed, 14 Dec 2022 15:28:57 +0000
Message-ID: <192285.rc1048616047@nixpkgs.nixlore.dev>
In-Reply-To: <192285.rc1045148983@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev> <192285.rc1045148983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#discussion_r1048616047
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

I looked at that earlier (see <https://github.com/NixOS/nixpkgs/pull/192285#issuecomment-1271386081> and following comments), but these don’t provide all the required functionality.
