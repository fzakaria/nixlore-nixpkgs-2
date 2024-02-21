From: "h3ndrik" <h3ndrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kasmweb: 1.12.0 -> 1.15.0
Date: Wed, 21 Feb 2024 12:57:34 +0000
Message-ID: <246777.rc1497497586@nixpkgs.nixlore.dev>
In-Reply-To: <246777.patch.5c1ed3ad5a60@nixpkgs.nixlore.dev>
References: <246777@nixpkgs.nixlore.dev> <246777.patch.5c1ed3ad5a60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246777#discussion_r1497497586
X-GitHub-Login: h3ndrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/kasmweb/initialize_kasmweb.sh b/nixos/modules/services/web-apps/kasmweb/initialize_kasmweb.sh
> @@ -112,3 +125,10 @@ sed -i -e "s/GUACTOKEN/@defaultGuacToken@/g" \
> [...]
>      @datastorePath@/conf/database/seed_data/default_agents.yaml
>  
> +
> +while [ ! -e @datastorePath@/.done_initing_data ]; do
> +    sleep 10;
> +done
> +
> +systemctl restart docker-kasm_proxy.service

This is called `podman-kasm_proxy.service` then.
