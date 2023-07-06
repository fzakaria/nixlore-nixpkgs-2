From: "Deric-W" <Deric-W@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lemmy: limit impurity by secrets
Date: Thu, 06 Jul 2023 01:48:36 +0000
Message-ID: <241562.rc1253824994@nixpkgs.nixlore.dev>
In-Reply-To: <241562.rc1252508405@nixpkgs.nixlore.dev>
References: <241562@nixpkgs.nixlore.dev> <241562.rc1252508405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241562#discussion_r1253824994
X-GitHub-Login: Deric-W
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

It prevents the path from being copied into the nix store.
