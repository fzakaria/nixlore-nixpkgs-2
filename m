From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lemmy: limit impurity by secrets
Date: Fri, 07 Jul 2023 04:18:43 +0000
Message-ID: <241562.rc1255229865@nixpkgs.nixlore.dev>
In-Reply-To: <241562.rc1252508405@nixpkgs.nixlore.dev>
References: <241562@nixpkgs.nixlore.dev> <241562.rc1252508405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241562#discussion_r1255229865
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

@pennae gives some good advice in the matrix room

> the suggestion is good. if someone wants the secret in the store they can do that with a path literal, and if they don't they can use a string literal

> that's the usual approach in modules: make it a path, and it's up to the user to supply a path-like string if they don't want copies into the store

An example of putting secrets into the nix store is VM tests.
