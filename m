From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] authelia: init at 4.37.5
Date: Tue, 07 Mar 2023 19:50:50 +0000
Message-ID: <180469.rc1128482396@nixpkgs.nixlore.dev>
In-Reply-To: <180469.rc1128460088@nixpkgs.nixlore.dev>
References: <180469@nixpkgs.nixlore.dev> <180469.rc1128460088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180469#discussion_r1128482396
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/authelia.nix b/nixos/modules/services/web-servers/authelia.nix
> @@ -0,0 +1,397 @@
> [...]
> +            message = ''
> +              Authelia requires a JWT Secret and a Storage Encryption Key to work.
> +              Either set them like so:
> +              services.authelia.${name}.secrets.jwtSecretFile = /my/path/to/jwtsecret;
> +              services.authelia.${name}.secrets.storageEncryptionKeyFile = /my/path/to/encryptionkey;
> +              Or set services.authelia.${name}.secrets.manual = true and provide them yourself via
> +              environmentVariables or settingsFiles.
> +              Do not include raw secrets in nix settings.

Do you mean remove line 380?
It's just an extra note just incase someone doesn't know, I dont think it causes any harm and might help a couple users
