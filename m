From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kasmweb: init at 1.12.0
Date: Mon, 02 Jan 2023 16:36:47 +0000
Message-ID: <208196.rc1060123546@nixpkgs.nixlore.dev>
In-Reply-To: <208196.patch.dbfe3bd2e70b@nixpkgs.nixlore.dev>
References: <208196@nixpkgs.nixlore.dev> <208196.patch.dbfe3bd2e70b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208196#discussion_r1060123546
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/kasmweb/initialize_kasmweb.sh b/nixos/modules/services/web-apps/kasmweb/initialize_kasmweb.sh
> @@ -0,0 +1,112 @@
> [...]
> +ln -sf @kasmweb@/bin @datastorePath@
> +rm -r @datastorePath@/conf
> +cp -r @kasmweb@/conf @datastorePath@
> +mkdir -p @datastorePath@/conf/nginx/containers.d
> +chmod -R a+rw @datastorePath@/conf
> +ln -sf @kasmweb@/www @datastorePath@
> +
> +@sed@ -i "s/username.*/username: @postgresUser@/g" @datastorePath@/conf/app/api.app.config.yaml

sed accepts multiline scripts. Use it to make this block more readable.
