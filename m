From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-appservice-irc: 0.38.0 -> 1.0.1
Date: Sun, 30 Jul 2023 20:13:01 +0000
Message-ID: <246188.rc1278612026@nixpkgs.nixlore.dev>
In-Reply-To: <246188.patch.69bc2ad72fb7@nixpkgs.nixlore.dev>
References: <246188@nixpkgs.nixlore.dev> <246188.patch.69bc2ad72fb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246188#discussion_r1278612026
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/appservice-irc.nix b/nixos/modules/services/matrix/appservice-irc.nix
> @@ -20,7 +20,7 @@ let
>    } ''
>      # The schema is given as yaml, we need to convert it to json
>      python -c 'import json; import yaml; import sys; json.dump(yaml.safe_load(sys.stdin), sys.stdout)' \
> -      < ${pkg}/lib/node_modules/matrix-appservice-irc/config.schema.yml \
> +      < ${pkg}/config.schema.yml \

Would be simpler to use `remarshal`, which is also widely used throughout `pkgs.formats`.

```
remarshal --if yaml --of json -i ${pkg}/config.schema.yml -o config.schema.json
```
