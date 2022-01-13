From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: allow empty archive base name
Date: Thu, 13 Jan 2022 07:27:02 +0000
Message-ID: <154061.rc783692294@nixpkgs.nixlore.dev>
In-Reply-To: <154061.patch.2104608642f3@nixpkgs.nixlore.dev>
References: <154061@nixpkgs.nixlore.dev> <154061.patch.2104608642f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154061#discussion_r783692294
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
> @@ -284,7 +284,7 @@ in {
>            };
>  
>            archiveBaseName = mkOption {
> -            type = types.strMatching "[^/{}]+";
> +            type = types.nullOr (types.strMatching "[^/{}]+");

`prune.prefix` is just a `str`, so this may still cause type errors. disabling pruning when `prune.prefix == null` makes sense, but that should be reflected in the types and descriptions of pruning options as well.
