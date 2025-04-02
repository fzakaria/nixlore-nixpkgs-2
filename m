From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: Move objectstore options into settings
Date: Wed, 02 Apr 2025 08:08:35 +0000
Message-ID: <245352.rc2024300332@nixpkgs.nixlore.dev>
In-Reply-To: <245352.patch.d4c1fd9c8fa5@nixpkgs.nixlore.dev>
References: <245352@nixpkgs.nixlore.dev> <245352.patch.d4c1fd9c8fa5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245352#discussion_r2024300332
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -275,6 +257,53 @@ in {
> [...]
> +        "objectstore": {
> +          "arguments": {
> +            "secret": "mysecret123"
> +          }
> +        }
> +      }
> +    '')
> +    (mkRemovedOptionModule [ "services" "nextcloud" "config" "objectstore" "sseCKeyFile" ] ''

This option is btw still used in some places here breaking evaluation.
That said, we'll probably want to load the secretsFile with LoadCredential now that the secret options for objectstore are being removed. cc @networkException
