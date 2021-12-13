From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] keycloak: add support for plugins
Date: Mon, 13 Dec 2021 16:05:51 +0000
Message-ID: <140406.rc767898944@nixpkgs.nixlore.dev>
In-Reply-To: <140406.patch.d6f50a5c8ec3@nixpkgs.nixlore.dev>
References: <140406@nixpkgs.nixlore.dev> <140406.patch.d6f50a5c8ec3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140406#discussion_r767898944
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/keycloak.nix b/nixos/modules/services/web-apps/keycloak.nix
> @@ -674,8 +682,20 @@ in
> [...]
> +                    else
> +                      install -m 0500 -o keycloak -g keycloak "$1" "/run/keycloak/deployments/"
> +                    fi
> +                  }
> +
>                    install -T -m 0400 -o keycloak -g keycloak '${cfg.database.passwordFile}' /run/keycloak/secrets/db_password
> -                '' + lib.optionalString (cfg.sslCertificate != null && cfg.sslCertificateKey != null) ''
> +                '' + lib.optionalString (cfg.plugins != []) (with lib; concatStringsSep "\n" (builtins.map (pl: "install_plugin ${escapeShellArg pl}") cfg.plugins))

```suggestion
                '' + lib.optionalString (cfg.plugins != []) (lib.concatStringsSep "\n" (map (pl: "install_plugin ${lib.escapeShellArg pl}") cfg.plugins))
```
