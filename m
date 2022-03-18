From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] makeWrapper: add `--chdir` and migrate most uses of `--run cd`
Date: Fri, 18 Mar 2022 23:48:34 +0000
Message-ID: <164746.rc830407584@nixpkgs.nixlore.dev>
In-Reply-To: <164746.patch.9160044f5f05@nixpkgs.nixlore.dev>
References: <164746@nixpkgs.nixlore.dev> <164746.patch.9160044f5f05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164746#discussion_r830407584
X-GitHub-Login: pennae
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

haven't tested the changes, but they look correct at first glance. this one in particular could benefit from escaping though:
```suggestion
          --chdir ${escapeShellArg cfg.dataDir} \
```
