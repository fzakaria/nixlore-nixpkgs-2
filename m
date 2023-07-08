From: "Deric-W" <Deric-W@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lemmy: limit impurity by secrets
Date: Sat, 08 Jul 2023 00:16:50 +0000
Message-ID: <241562.rc1256644898@nixpkgs.nixlore.dev>
In-Reply-To: <241562.rc1252508405@nixpkgs.nixlore.dev>
References: <241562@nixpkgs.nixlore.dev> <241562.rc1252508405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241562#discussion_r1256644898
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

I think copying secrets in the Nix store is almost pointless since it is world readable and if it is really necessary a store path can be generated manually.
Doing it implicitly could lead to users accidentally copying their secrets to the Nix store.
