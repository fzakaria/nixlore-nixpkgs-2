From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/aesmd: add qcnl config
Date: Tue, 20 Jun 2023 11:47:03 +0000
Message-ID: <181347.rc1235147887@nixpkgs.nixlore.dev>
In-Reply-To: <181347.patch.a7fab34279f4@nixpkgs.nixlore.dev>
References: <181347@nixpkgs.nixlore.dev> <181347.patch.a7fab34279f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181347#discussion_r1235147887
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/aesmd.nix b/nixos/modules/services/security/aesmd.nix
> @@ -163,8 +268,16 @@ in
>            BindReadOnlyPaths = [
>              builtins.storeDir
>              # Hardcoded path AESM_CONFIG_FILE in psw/ae/aesm_service/source/utils/aesm_config.cpp
> -            "${configFile}:/etc/aesmd.conf"
> -          ];
> +            "${aesmdConfigFile}:/etc/aesmd.conf"
> +          ]
> +          ++ optional (!isNull cfg.qcnl) (let

```suggestion
          ++ optional (cfg.qcnl != null) (let
```
