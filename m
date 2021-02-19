From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-appservice-irc: init at 0.20.1
Date: Fri, 19 Feb 2021 00:10:48 +0000
Message-ID: <95854.rc578835295@nixpkgs.nixlore.dev>
In-Reply-To: <95854.rc571714571@nixpkgs.nixlore.dev>
References: <95854@nixpkgs.nixlore.dev> <95854.rc571714571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95854#discussion_r578835295
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-appservice-irc.nix b/nixos/modules/services/misc/matrix-appservice-irc.nix
> @@ -0,0 +1,193 @@
> [...]
> +        if ! [ -f "${registrationFile}" ]; then
> +          ${bin} -c ${configFile} -f ${registrationFile} -r -u ${cfg.registrationUrl} -l ${cfg.localpart}
> +        fi
> +
> +        # Allow synapse access to the registration
> +        if ${getBin pkgs.glibc}/bin/getent group matrix-synapse > /dev/null; then
> +          chgrp matrix-synapse ${registrationFile}
> +          chmod g+r ${registrationFile}

Yep, let's address that when another homeserver implements the appservice protocol.

Edit: the appservice protocol *is* specified.
https://matrix.org/docs/spec/application_service/latest
