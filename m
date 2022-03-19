From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] makeWrapper: add `--chdir` and migrate most uses of `--run cd`
Date: Sat, 19 Mar 2022 08:47:09 +0000
Message-ID: <164746.rc830459216@nixpkgs.nixlore.dev>
In-Reply-To: <164746.rc830407584@nixpkgs.nixlore.dev>
References: <164746@nixpkgs.nixlore.dev> <164746.rc830407584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164746#discussion_r830459216
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/etebase-server.nix b/nixos/modules/services/misc/etebase-server.nix
> @@ -166,7 +166,7 @@ in
>        } ''
>          makeWrapper ${pythonEnv}/bin/etebase-server \
>            $out/bin/etebase-server \
> -          --run "cd ${cfg.dataDir}" \
> +          --chdir ${cfg.dataDir} \

Fixed, thanks. That seems to be the only one in `nixos` that comes from arbitrary user input.
