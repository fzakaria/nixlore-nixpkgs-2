From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] plausible: init at 1.3.0
Date: Mon, 24 May 2021 13:25:12 +0000
Message-ID: <124055.rc637942258@nixpkgs.nixlore.dev>
In-Reply-To: <124055.rc637535410@nixpkgs.nixlore.dev>
References: <124055@nixpkgs.nixlore.dev> <124055.rc637535410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124055#discussion_r637942258
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/plausible.nix b/nixos/modules/services/web-apps/plausible.nix
> @@ -0,0 +1,270 @@
> [...]
> +              ${pkgs.plausible}/migrate.sh
> +              ${optionalString cfg.adminUser.activate ''
> +                if ! ${pkgs.plausible}/init-admin.sh | grep 'already exists'; then
> +                  psql -d plausible <<< "UPDATE users SET email_verified=true;"
> +                fi
> +              ''}
> +            ''} plausible-setup";
> +            ExecStart = "@${pkgs.writeShellScript "plausible" ''

I'm aware they don't recommend `EnvironmentFile` for secrets... but they don't have a world readable nix store to deal with 😄 

You're right, though. I should have mentioned `LoadCredential`, especially because this runs as `DynamicUser`, which implies these secrets are already world readable the way this module is.

Great suggestion!
