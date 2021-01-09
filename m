From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/acme: Fixes for account creation and remove tmpfiles usage
Date: Sat, 09 Jan 2021 14:39:05 +0000
Message-ID: <106857.rc554434297@nixpkgs.nixlore.dev>
In-Reply-To: <106857.rc551012539@nixpkgs.nixlore.dev>
References: <106857@nixpkgs.nixlore.dev> <106857.rc551012539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106857#discussion_r554434297
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
> @@ -54,23 +59,34 @@ let
> [...]
> +  # Ensures that directories which are shared across all certs
> +  # exist and have the correct user and group, since group
> +  # is configurable on a per-cert basis.
> +  userMigrationService = let
>      script = with builtins; concatStringsSep "\n" (mapAttrsToList (cert: data: ''
> -      for fixpath in /var/lib/acme/${escapeShellArg cert} /var/lib/acme/.lego/${escapeShellArg cert}; do
> +      chown -R acme .lego/accounts
> +      for fixpath in ${escapeShellArg cert} .lego/${escapeShellArg cert}; do

Ah right, I had not seen it :°
