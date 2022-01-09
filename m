From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] BaGet package and service
Date: Sun, 09 Jan 2022 03:43:46 +0000
Message-ID: <154013.rc780730998@nixpkgs.nixlore.dev>
In-Reply-To: <154013.patch.74a88c4961fa@nixpkgs.nixlore.dev>
References: <154013@nixpkgs.nixlore.dev> <154013.patch.74a88c4961fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154013#discussion_r780730998
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/baget.nix b/nixos/modules/services/web-apps/baget.nix
> @@ -0,0 +1,170 @@
> [...]
> +        RestrictNamespaces = true;
> +        LockPersonality = true;
> +        RemoveIPC = true;
> +        RestrictAddressFamilies = [ "AF_INET" "AF_INET6" ];
> +        SystemCallFilter = [ "@system-service" "~@privileged" ];
> +      };
> +      script = ''
> +        jq --arg apiKey "$(cat "$CREDENTIALS_DIRECTORY/api_key")" '.ApiKey = $apiKey' ${configFile} > appsettings.json

this can leak the api key through the process list. if that's a problem you can do something like
```
jq --slurp '.[0] + { "ApiKey": .[1] }' ${configFile} <(jq -R "$CREDENTIALS_DIRECTORY/api_key")
```
to keep the secret hidden.
