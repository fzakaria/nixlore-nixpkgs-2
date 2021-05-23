From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] plausible: init at 1.3.0
Date: Sun, 23 May 2021 15:52:09 +0000
Message-ID: <124055.rc637565955@nixpkgs.nixlore.dev>
In-Reply-To: <124055.rc637467872@nixpkgs.nixlore.dev>
References: <124055@nixpkgs.nixlore.dev> <124055.rc637467872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124055#discussion_r637565955
X-GitHub-Login: Ma27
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

The `DynamicUser` is called `plausible` (i.e. equal to the service-name) as long as the unit is running. Since `plausible` is also a valid postgresql user, the peer auth works fine, so AFAIU no need to statically add a user.
