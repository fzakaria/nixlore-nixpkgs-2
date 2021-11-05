From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/agate: init
Date: Fri, 05 Nov 2021 14:49:07 +0000
Message-ID: <141650.rc743727463@nixpkgs.nixlore.dev>
In-Reply-To: <141650.rc742957559@nixpkgs.nixlore.dev>
References: <141650@nixpkgs.nixlore.dev> <141650.rc742957559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141650#discussion_r743727463
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/agate.nix b/nixos/modules/services/web-servers/agate.nix
> @@ -0,0 +1,122 @@
> [...]
> +          User = "agate";
> +          Group = "agate";
> +          NoNewPrivileges = true;
> +          LimitNOFILE = 65536;
> +        };
> +      };
> +
> +    environment.systemPackages = [ cfg.package ];

Looks like this would be what's required for the certs using `openssl`:
```bash
#!/usr/bin/env bash

domain="example.com"
# create private key
openssl genpkey -outform DER -out $domain/key.der -algorithm RSA -pkeyopt rsa_keygen_bits:4096

# create config file:
# the generated certificates must not be CA-capable, otherwise rustls complains
cat >openssl.conf <<EOT
[req]
default_bits = 4096
distinguished_name = req_distinguished_name
req_extensions = req_ext
prompt = no
[v3_ca]
basicConstraints = critical, CA:false
[req_distinguished_name]
commonName = $domain
[req_ext]
subjectAltName = DNS:$domain
EOT

openssl req -new -sha256 -out request.csr -key $domain/key.der -keyform DER -config openssl.conf

openssl x509 -req -sha256 -days 3650 -in request.csr -outform DER -out $domain/cert.der \
	-extensions req_ext -extfile openssl.conf -signkey $domain/key.der -keyform DER
```
https://github.com/mbrubeck/agate/blob/master/tests/data/multicert/create_certs.sh

I guess due to messing about with disabling CA-capable etc it's a bit difficult so maybe I will leave it in
