From: "kevinboulain" <kevinboulain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: run compact after prune
Date: Fri, 31 Mar 2023 14:47:57 +0000
Message-ID: <224072.rc1154571242@nixpkgs.nixlore.dev>
In-Reply-To: <224072.patch.d37ee8222bbc@nixpkgs.nixlore.dev>
References: <224072@nixpkgs.nixlore.dev> <224072.patch.d37ee8222bbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224072#discussion_r1154571242
X-GitHub-Login: kevinboulain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
> @@ -66,6 +66,7 @@ let
>        ${mkKeepArgs cfg} \
>        ${optionalString (cfg.prune.prefix != null) "--glob-archives ${escapeShellArg "${cfg.prune.prefix}*"}"} \
>        $extraPruneArgs
> +    borg compact

(Not a maintainer.) I believe you should pass [`$extraArgs`](https://github.com/NixOS/nixpkgs/blob/a575c243c23e2851b78c00e9fa245232926ec32f/nixos/modules/services/backup/borgbackup.nix#L584-L592) to stay consistent with the module's API.
