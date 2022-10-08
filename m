From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keycloak: fix missing quotes for admin password
Date: Sat, 08 Oct 2022 23:02:38 +0000
Message-ID: <195142.rc990706053@nixpkgs.nixlore.dev>
In-Reply-To: <195142.patch.e06e8383f117@nixpkgs.nixlore.dev>
References: <195142@nixpkgs.nixlore.dev> <195142.patch.e06e8383f117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195142#discussion_r990706053
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/keycloak.nix b/nixos/modules/services/web-apps/keycloak.nix
> @@ -637,7 +637,7 @@ in
>                cp $CREDENTIALS_DIRECTORY/ssl_{cert,key} /run/keycloak/ssl/
>              '' + ''
>                export KEYCLOAK_ADMIN=admin
> -              export KEYCLOAK_ADMIN_PASSWORD=${cfg.initialAdminPassword}
> +              export KEYCLOAK_ADMIN_PASSWORD="${cfg.initialAdminPassword}"

I think this should maybe be

```suggestion
              export KEYCLOAK_ADMIN_PASSWORD=${lib.escapeShellArg cfg.initialAdminPassword}
```

Which should handle e.g. a password containing a `"`.
