From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: validate config at build time
Date: Sat, 24 Dec 2022 17:14:35 +0000
Message-ID: <205561.rc1056854684@nixpkgs.nixlore.dev>
In-Reply-To: <205561.patch.a768871934dd@nixpkgs.nixlore.dev>
References: <205561@nixpkgs.nixlore.dev> <205561.patch.a768871934dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205561#discussion_r1056854684
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -391,6 +391,38 @@ let
> [...]
> +    openssl x509 -req -days 1 -in server.csr -signkey $out/server.key -out $out/server.crt
> +  '';
> +  validatedConfigFile = pkgs.runCommand "validated-nginx.conf" { nativeBuildInputs = [ cfg.package ]; } ''
> +    # nginx absolutely wants to read the certificates even when told to only validate config, so let's provide fake certs
> +    sed ${configFile} \
> +    -e "s|ssl_certificate .*;|ssl_certificate ${snakeOilCert}/server.crt;|g" \
> +    -e "s|ssl_trusted_certificate .*;|ssl_trusted_certificate ${snakeOilCert}/server.crt;|g" \
> +    -e "s|ssl_certificate_key .*;|ssl_certificate_key ${snakeOilCert}/server.key;|g" \

I am not sure how robust the regex is. For using the nix options it is certainly enough.
