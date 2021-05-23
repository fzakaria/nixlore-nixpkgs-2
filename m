From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] plausible: init at 1.3.0
Date: Sun, 23 May 2021 00:41:17 +0000
Message-ID: <124055.rc637467872@nixpkgs.nixlore.dev>
In-Reply-To: <124055.patch.885512d693d4@nixpkgs.nixlore.dev>
References: <124055@nixpkgs.nixlore.dev> <124055.patch.885512d693d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124055#discussion_r637467872
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/plausible.nix b/nixos/modules/services/web-apps/plausible.nix
> @@ -0,0 +1,270 @@
> [...]
> +            ${if cfg.mail.smtp.user != null then "SMTP_USER_NAME" else null} = cfg.mail.smtp.user;
> +          };
> +
> +          path = [ pkgs.plausible ]
> +            ++ optional cfg.database.postgres.setup config.services.postgresql.package;
> +
> +          serviceConfig = {
> +            DynamicUser = true;

Just curious to discuss a little this.
The default postgres authentication going through the socket will be `peer`, not having a fixed user run the app, that would mean that you have to change the authentication mechanism to `trust` right?

The alternative being to create a user `plausible` and run it from him. You can make it a `isSystemUser`. 

Just want to make sure I'm not missing something here.
