From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lemmy: limit impurity by secrets
Date: Wed, 05 Jul 2023 03:55:41 +0000
Message-ID: <241562.rc1252508405@nixpkgs.nixlore.dev>
In-Reply-To: <241562.patch.6b828c81171a@nixpkgs.nixlore.dev>
References: <241562@nixpkgs.nixlore.dev> <241562.patch.6b828c81171a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241562#discussion_r1252508405
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lemmy.nix b/nixos/modules/services/web-apps/lemmy.nix
> @@ -224,21 +254,20 @@ in
> [...]
>          '';
>  
>          serviceConfig = {
>            DynamicUser = true;
>            RuntimeDirectory = "lemmy";
>            ExecStart = "${cfg.server.package}/bin/lemmy_server";
> -          LoadCredential = mkIf (cfg.secretFile != null) "secretFile:${toString cfg.secretFile}";
> +          LoadCredential = lib.foldlAttrs (acc: option: data: acc ++ [ "${option}:${toString data.value}" ]) [] secrets;

```suggestion
          LoadCredential = lib.foldlAttrs (acc: option: data: acc ++ [ "${option}:${data.value}" ]) [] secrets;
```
