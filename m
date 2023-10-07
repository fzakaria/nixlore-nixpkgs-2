From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] c2FmZQ: init at 0.4.8
Date: Sat, 07 Oct 2023 10:47:43 +0000
Message-ID: <258558.rc1349503589@nixpkgs.nixlore.dev>
In-Reply-To: <258558.rc1348750362@nixpkgs.nixlore.dev>
References: <258558@nixpkgs.nixlore.dev> <258558.rc1348750362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258558#discussion_r1349503589
X-GitHub-Login: hmenke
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

Yes, they can all be enabled at once, although I don't know which one will take precedence. From a security standpoint, however, only `-passphrase-file` makes sense. I've removed the other two options and also used systemd's `LoadCredential` to pass the file securely into the service.
