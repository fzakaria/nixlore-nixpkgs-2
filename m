From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kasmweb: init at 1.12.0
Date: Thu, 05 Jan 2023 15:04:03 +0000
Message-ID: <208196.rc1062573654@nixpkgs.nixlore.dev>
In-Reply-To: <208196.patch.dbfe3bd2e70b@nixpkgs.nixlore.dev>
References: <208196@nixpkgs.nixlore.dev> <208196.patch.dbfe3bd2e70b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208196#discussion_r1062573654
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/kasmweb/initialize_kasmweb.sh b/nixos/modules/services/web-apps/kasmweb/initialize_kasmweb.sh
> @@ -0,0 +1,115 @@
> [...]
> +
> +if [ -e @sslCertificate@ ]; then
> +    cp @sslCertificate@ @datastorePath@/certs/kasm_nginx.crt
> +    cp @sslCertificateKey@ @datastorePath@/certs/kasm_nginx.key
> +fi
> +
> +sed -i "s/username.*/username: @postgresUser@/g" @datastorePath@/conf/app/api.app.config.yaml
> +sed -i "s/password.*/password: @postgresPassword@/g" @datastorePath@/conf/app/api.app.config.yaml

"Compress" these blocks of sed-itions as (example):

```suggestion
sed -i -e "s/username.*/username: @postgresUser@/g" \
       -e "s/password.*/password: @postgresPassword@/g" \
          @datastorePath@/conf/app/api.app.config.yaml
```
