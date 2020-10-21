From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/keycloak: Init
Date: Wed, 21 Oct 2020 15:40:22 +0000
Message-ID: <99906.rc509395239@nixpkgs.nixlore.dev>
In-Reply-To: <99906.rc500935349@nixpkgs.nixlore.dev>
References: <99906@nixpkgs.nixlore.dev> <99906.rc500935349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99906#discussion_r509395239
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/keycloak.nix b/nixos/modules/services/web-apps/keycloak.nix
> @@ -0,0 +1,441 @@
> [...]
> +            ExecStartPre = systemdPrefixScript "startPre" "+" (''
> +              set -eu
> +
> +              if ! [[ -d /var/lib/keycloak/configuration ]]; then
> +                  cp -r ${cfg.package}/standalone/configuration /var/lib/keycloak/
> +              fi
> +
> +              if ! [[ -e ${cfg.databasePasswordFile} ]]; then

I removed the asserts. If any of the files are configured incorrectly keycloak won't be started and the error message will be pretty clear.
