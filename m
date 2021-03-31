From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] matrix-appservice-irc: init at 0.25.0
Date: Wed, 31 Mar 2021 22:46:32 +0000
Message-ID: <113988.rc605267638@nixpkgs.nixlore.dev>
In-Reply-To: <113988.patch.fe228cb25b88@nixpkgs.nixlore.dev>
References: <113988@nixpkgs.nixlore.dev> <113988.patch.fe228cb25b88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113988#discussion_r605267638
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-appservice-irc.nix b/nixos/modules/services/misc/matrix-appservice-irc.nix
> @@ -0,0 +1,209 @@
> [...]
> +      before = [ "matrix-synapse.service" ]; # So the registration can be used by Synapse
> +      wantedBy = [ "multi-user.target" ];
> +
> +      preStart = ''
> +        umask 077
> +        # Generate key for crypting passwords
> +        if ! [ -f "${cfg.settings.ircService.passwordEncryptionKeyPath}" ]; then
> +          ${pkgs.openssl}/bin/openssl genpkey -out "${cfg.settings.ircService.passwordEncryptionKeyPath}" -outform PEM -algorithm RSA -pkeyopt "rsa_keygen_bits:${toString cfg.passwordKeyLength}"

Split this into multiple lines.
