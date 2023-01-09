From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/photoprism: init module
Date: Mon, 09 Jan 2023 21:01:07 +0000
Message-ID: <207567.rc1065103819@nixpkgs.nixlore.dev>
In-Reply-To: <207567.rc1059801111@nixpkgs.nixlore.dev>
References: <207567@nixpkgs.nixlore.dev> <207567.rc1059801111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207567#discussion_r1065103819
X-GitHub-Login: Stunkymonkey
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

Is solved.
