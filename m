From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] plausible: init at 1.3.0
Date: Sun, 23 May 2021 16:06:32 +0000
Message-ID: <124055.rc637567602@nixpkgs.nixlore.dev>
In-Reply-To: <124055.rc637535410@nixpkgs.nixlore.dev>
References: <124055@nixpkgs.nixlore.dev> <124055.rc637535410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124055#discussion_r637567602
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

I've noticed the pattern that people ask for both the key and value in secrets files.

You still could have an option per file, but simply append each option to the `EnvironmentFile` list.

I'm mostly just mentioning this as an alternative to avoid shell scripting. Both ways have pros and cons.
