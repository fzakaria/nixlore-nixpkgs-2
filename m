From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] mjolnir: init at 1.1.20, nixos/mjolnir: init, nixos/pantalaimon: init
Date: Mon, 14 Jun 2021 15:12:22 +0000
Message-ID: <123896.rc651039116@nixpkgs.nixlore.dev>
In-Reply-To: <123896.patch.87ef832e49f9@nixpkgs.nixlore.dev>
References: <123896@nixpkgs.nixlore.dev> <123896.patch.87ef832e49f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123896#discussion_r651039116
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mjolnir.nix b/nixos/modules/services/matrix/mjolnir.nix
> @@ -0,0 +1,239 @@
> [...]
> +    ''
> +      # mjolnir will try to load a config from "./config/default.yaml" in the working directory
> +      # -> let's place the generated config there
> +      mkdir -p ${cfg.dataPath}/config
> +
> +      # merge all config files into one, overriding settings of the previous one with the next config
> +      # e.g. "eval-all 'select(fileIndex == 0) * select(fileIndex == 1)' filea.yaml fileb.yaml" will merge filea.yaml with fileb.yaml
> +      ${pkgs.yq-go}/bin/yq eval-all -P '${yqEvalStr}' ${yqEvalArgs} > ${cfg.dataPath}/config/default.yaml

If yq fails this script exits 0, letting the service continue. This should probably use `set -e` to avoid that.
