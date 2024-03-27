From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/soju: add admin socket option and sojuctl wrapper
Date: Wed, 27 Mar 2024 17:50:02 +0000
Message-ID: <258520.rc1541580880@nixpkgs.nixlore.dev>
In-Reply-To: <258520.patch.d772ac182f94@nixpkgs.nixlore.dev>
References: <258520@nixpkgs.nixlore.dev> <258520.patch.d772ac182f94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258520#discussion_r1541580880
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/soju.nix b/nixos/modules/services/networking/soju.nix
> @@ -5,7 +5,10 @@ with lib;
>  let
>    cfg = config.services.soju;
>    stateDir = "/var/lib/soju";
> -  listenCfg = concatMapStringsSep "\n" (l: "listen ${l}") cfg.listen;
> +  runtimeDir = "/run/soju";
> +  listen = cfg.listen ++
> +    (optional cfg.adminSocket.enable "unix+admin://${runtimeDir}/admin");

```suggestion
  listen = cfg.listen
    ++ optional cfg.adminSocket.enable "unix+admin:///run/soju/admin";
```
nit
