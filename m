From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/libretranslate: init
Date: Wed, 12 Jul 2023 11:22:06 +0000
Message-ID: <243050.rc1261035082@nixpkgs.nixlore.dev>
In-Reply-To: <243050.patch.cbec672b38a4@nixpkgs.nixlore.dev>
References: <243050@nixpkgs.nixlore.dev> <243050.patch.cbec672b38a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243050#discussion_r1261035082
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/libretranslate.nix b/nixos/modules/services/web-apps/libretranslate.nix
> @@ -0,0 +1,203 @@
> [...]
> +    sudo=exec
> +    if [[ "$USER" != ${cfg.user} ]]; then
> +      sudo='exec /run/wrappers/bin/sudo -u ${cfg.user} --preserve-env'
> +    fi
> +    $sudo ${cfg.package}/bin/ltmanage keys --api-keys-db-path ${cfg.dataDir}/db/api_keys.db "$@"
> +  '';
> +
> +in {

There should be `meta.maintainers` and `meta.doc`. NixOS test would be great to have too.
