From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-appservice-irc: init at 0.20.1
Date: Thu, 18 Feb 2021 23:55:44 +0000
Message-ID: <95854.rc578829750@nixpkgs.nixlore.dev>
In-Reply-To: <95854.patch.f4e79cbde01d@nixpkgs.nixlore.dev>
References: <95854@nixpkgs.nixlore.dev> <95854.patch.f4e79cbde01d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95854#discussion_r578829750
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-appservice-irc.nix b/nixos/modules/services/misc/matrix-appservice-irc.nix
> @@ -0,0 +1,193 @@
> [...]
> +        # Generate key for crypting passwords
> +        if ! [ -f "${cfg.settings.ircService.passwordEncryptionKeyPath}" ]; then
> +          ${pkgs.openssl}/bin/openssl genpkey -out "${cfg.settings.ircService.passwordEncryptionKeyPath}" -outform PEM -algorithm RSA -pkeyopt "rsa_keygen_bits:${toString cfg.passwordKeyLength}"
> +        fi
> +
> +        # Generate registration
> +        if ! [ -f "${registrationFile}" ]; then
> +          ${bin} -c ${configFile} -f ${registrationFile} -r -u ${cfg.registrationUrl} -l ${cfg.localpart}

This will be generated once and never be updated, even when the configuration changes.
