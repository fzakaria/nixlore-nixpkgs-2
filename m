From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keycloak: Switch to the new Quarkus version of Keycloak
Date: Wed, 06 Apr 2022 12:27:08 +0000
Message-ID: <167378.rc843884797@nixpkgs.nixlore.dev>
In-Reply-To: <167378.rc843284393@nixpkgs.nixlore.dev>
References: <167378@nixpkgs.nixlore.dev> <167378.rc843284393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167378#discussion_r843884797
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/keycloak.nix b/nixos/modules/services/web-apps/keycloak.nix
> @@ -752,41 +598,37 @@ in
>                  "mysql.service"
>                ]
>                else [ ];
> +            secretPaths = catAttrs "_secret" (collect isSecret cfg.settings);
> +            mkSecretReplacement = file: ''
> +              replace-secret ${hashString "sha256" file} $CREDENTIALS_DIRECTORY/${baseNameOf file} /run/keycloak/conf/keycloak.conf
> +            '';
> +            secretReplacements = lib.concatMapStrings mkSecretReplacement secretPaths;

One of the issues the secrets handling solves is Keycloak's access to the secrets - it's run in `DynamicUser` mode, so access to the files is provided by systemd through the use of `LoadCredential` - `vault-dir` would still have to be a directory Keycloak has access to. The `vault` and `vault-dir` options also seem to be of limited use: https://www.keycloak.org/server/vault. I think providing a general solution like this is better. Only the SSL certificate files are handled specially, since they're not supposed to be substituted into the config file - all other secrets are handled the same way and any user supplied option can contain a secret. This is how it's implemented in several other modules and I've been thinking about deduplicating the implementation of it and adding a `secret` type, but it felt a bit out-of-scope for this.
