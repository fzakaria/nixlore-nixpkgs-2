From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/photoprism: init module
Date: Sun, 01 Jan 2023 22:28:55 +0000
Message-ID: <207567.rc1059801111@nixpkgs.nixlore.dev>
In-Reply-To: <207567.patch.fb9e8b9bd4f5@nixpkgs.nixlore.dev>
References: <207567@nixpkgs.nixlore.dev> <207567.patch.fb9e8b9bd4f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207567#discussion_r1059801111
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/photoprism.nix b/nixos/modules/services/web-apps/photoprism.nix
> @@ -0,0 +1,139 @@
> [...]
> +      '';
> +
> +      # reminder: easier password configuration: https://github.com/photoprism/photoprism/pull/2302
> +      script = ''
> +        ${lib.optionalString (cfg.passwordFile != null) ''
> +          export PHOTOPRISM_ADMIN_PASSWORD=$(cat "$CREDENTIALS_DIRECTORY/PHOTOPRISM_ADMIN_PASSWORD")
> +        ''}
> +        ${cfg.package}/bin/photoprism migrations run -f

this might be better off as a pre-start script, just to make systemd not assume the service is running as long as a migration is still going.
