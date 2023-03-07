From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] authelia: init at 4.37.5
Date: Tue, 07 Mar 2023 19:43:22 +0000
Message-ID: <180469.rc1128474073@nixpkgs.nixlore.dev>
In-Reply-To: <180469.rc1128453387@nixpkgs.nixlore.dev>
References: <180469@nixpkgs.nixlore.dev> <180469.rc1128453387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180469#discussion_r1128474073
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/authelia.nix b/nixos/modules/services/web-servers/authelia.nix
> @@ -0,0 +1,397 @@
> [...]
> +              AUTHELIA_STORAGE_ENCRYPTION_KEY_FILE = instance.secrets.storageEncryptionKeyFile;
> +              AUTHELIA_SESSION_SECRET_FILE = instance.secrets.sessionSecretFile;
> +              AUTHELIA_IDENTITY_PROVIDERS_OIDC_ISSUER_PRIVATE_KEY_FILE = instance.secrets.oidcIssuerPrivateKeyFile;
> +              AUTHELIA_IDENTITY_PROVIDERS_OIDC_HMAC_SECRET_FILE = instance.secrets.oidcHmacSecretFile;
> +            })
> +            // instance.environmentVariables;
> +
> +          preStart = "${execCommand} ${configArg} validate-config";

Well we would have to implement every single setting and add assertions for conflicting/suddenly required values.

I have done some of that with the hard-required secrets that cause authelia to die if missing.

Also it wouldn't catch issues for cases using the catchall environmentVariables or configFiles options.
Nginx has a similar prestart config check
