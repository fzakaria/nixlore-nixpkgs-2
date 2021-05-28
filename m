From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] plausible: init at 1.3.0
Date: Fri, 28 May 2021 23:52:19 +0000
Message-ID: <124055.rc641858387@nixpkgs.nixlore.dev>
In-Reply-To: <124055.rc637535410@nixpkgs.nixlore.dev>
References: <124055@nixpkgs.nixlore.dev> <124055.rc637535410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124055#discussion_r641858387
X-GitHub-Login: happysalada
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

There is an ongoing conversation regarding LoadCredential at the moment with the systemd guys.
It is broken with the current systemd (247) but it should be fixed with the next one. There is a PR for it at the moment but not merged.
Second point is you can only use files for credentials. I'm still a bit confused how this should be used with environment variable for example. Should you separate all your env vars into separate files and then source them in your web application? I'm not sure.
Trying to give more information in case you are considering LoadCredential. Not making a recommendation for it though.
