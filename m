From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/privacyidea: use envsubst to avoid leaking secrets to the store
Date: Wed, 31 Mar 2021 10:40:59 +0000
Message-ID: <116639.rc604787963@nixpkgs.nixlore.dev>
In-Reply-To: <116639.patch.4a4f7dfb7714@nixpkgs.nixlore.dev>
References: <116639@nixpkgs.nixlore.dev> <116639.patch.4a4f7dfb7714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116639#discussion_r604787963
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/privacyidea.nix b/nixos/modules/services/security/privacyidea.nix
> @@ -57,6 +57,18 @@ in
> [...]
> +        type = types.nullOr types.path;
> +        default = null;
> +        example = "/root/privacyidea.env";
> +        description = ''
> +          File to load as environment file. Environment variables
> +          from this file will be interpolated into the config file
> +          using envsubst with this syntax:
> +          <literal>$ENVIRONMENT ''${VARIABLE}</literal>

This example is confusing: it explains how to set the _other_ options in order to have them substituted in; I'd prefer a fuller explanation (with an example along the lines of `services.privacyidea = {secretKey = "$SECRET_KEY"; environmentFile = "/root/privacyidea.env";}` plus sample contents of `/root/privacyidea.env`), or just leaving it entirely up to the user to work it out (cut off after `… using envsubst.`)
