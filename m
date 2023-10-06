From: "schuelermine" <schuelermine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] c2FmZQ: init at 0.4.8
Date: Fri, 06 Oct 2023 13:51:02 +0000
Message-ID: <258558.rc1348750362@nixpkgs.nixlore.dev>
In-Reply-To: <258558.r1661900718@nixpkgs.nixlore.dev>
References: <258558@nixpkgs.nixlore.dev> <258558.r1661900718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258558#discussion_r1348750362
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/c2FmZQ-server.nix b/nixos/modules/services/web-apps/c2FmZQ-server.nix
> @@ -0,0 +1,214 @@
> [...]
> +        "-autocert-address" cfg.autocertAddress
> +        (optionalString cfg.allowNewAccounts "-allow-new-accounts")
> +        (optionalString cfg.autoApproveNewAccounts "-auto-approve-new-accounts")
> +        "-verbose" (toString cfg.verbose)
> +        (optionalString cfg.encryptMetadata "-encrypt-metadata")
> +        "-passphrase-command" cfg.passphraseCommand
> +        "-passphrase-file" cfg.passphraseFile
> +        "-passphrase" cfg.passphrase

Can these options really all be enabled at once? Consider using `optional` or `optionals`.
