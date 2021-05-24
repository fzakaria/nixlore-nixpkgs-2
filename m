From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] plausible: init at 1.3.0
Date: Mon, 24 May 2021 02:01:25 +0000
Message-ID: <124055.rc637643218@nixpkgs.nixlore.dev>
In-Reply-To: <124055.patch.885512d693d4@nixpkgs.nixlore.dev>
References: <124055@nixpkgs.nixlore.dev> <124055.patch.885512d693d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124055#discussion_r637643218
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/plausible.nix b/nixos/modules/services/web-apps/plausible.nix
> @@ -0,0 +1,270 @@
> [...]
> +
> +let
> +  cfg = config.services.plausible;
> +
> +  envSecrets = ''
> +    export ADMIN_USER_PWD="$(<${cfg.adminUser.passwordFile})"
> +    export SECRET_KEY_BASE="$(<${cfg.server.secretKeybaseFile})"
> +    export RELEASE_TMP=/var/lib/plausible/tmp

not sure this one needs to be a secret. You could potentially just add it to the environment
