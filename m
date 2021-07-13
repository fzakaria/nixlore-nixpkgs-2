From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] plausible: init at 1.3.0
Date: Tue, 13 Jul 2021 10:19:29 +0000
Message-ID: <124055.rc668629627@nixpkgs.nixlore.dev>
In-Reply-To: <124055.rc668400359@nixpkgs.nixlore.dev>
References: <124055@nixpkgs.nixlore.dev> <124055.rc668400359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124055#discussion_r668629627
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/plausible.nix b/nixos/modules/services/web-apps/plausible.nix
> @@ -0,0 +1,273 @@
> [...]
> +              ${pkgs.plausible}/createdb.sh
> +              ${pkgs.plausible}/migrate.sh
> +              ${optionalString cfg.adminUser.activate ''
> +                if ! ${pkgs.plausible}/init-admin.sh | grep 'already exists'; then
> +                  psql -d plausible <<< "UPDATE users SET email_verified=true;"
> +                fi
> +              ''}
> +            ''} plausible-setup";

To quote `systemd.service(5)`:

> If the executable path is prefixed with "@", the second specified
> token will be passed as "argv[0]" to the executed process (instead of
> the actual filename), followed by the further arguments specified.

A similar approach for shorter names is done in e.g. the module of Hydra or the firewall :) 

Does that answer your question?
