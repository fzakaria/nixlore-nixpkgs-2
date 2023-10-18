From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] c2FmZQ: init at 0.4.8
Date: Wed, 18 Oct 2023 15:45:53 +0000
Message-ID: <258558.rc1364110635@nixpkgs.nixlore.dev>
In-Reply-To: <258558.r1685451141@nixpkgs.nixlore.dev>
References: <258558@nixpkgs.nixlore.dev> <258558.r1685451141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258558#discussion_r1364110635
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/c2FmZQ-server.nix b/nixos/modules/services/web-apps/c2FmZQ-server.nix
> @@ -0,0 +1,158 @@
> [...]
> +        "-path-prefix" cfg.pathPrefix
> +        "-base-url" cfg.baseUrl
> +        "-redirect-404" cfg.redirect404
> +        (optionalString cfg.allowNewAccounts "-allow-new-accounts")
> +        (optionalString cfg.autoApproveNewAccounts "-auto-approve-new-accounts")
> +        "-verbose" (toString cfg.verbose)
> +        (optionalString cfg.encryptMetadata "-encrypt-metadata")
> +        (optionalString cfg.enableWebapp "-enable-webapp")

These `optionalString` result in empty strings, which `escapeShellArgs` will encode as `''`. I'd rather phrase this as a sequence of `] ++ lib.optional condition "-flag" ++ [`
