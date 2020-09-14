From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restic: allow prune without backup
Date: Mon, 14 Sep 2020 00:44:42 +0000
Message-ID: <97937.rc487600790@nixpkgs.nixlore.dev>
In-Reply-To: <97937.rc487599430@nixpkgs.nixlore.dev>
References: <97937@nixpkgs.nixlore.dev> <97937.rc487599430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97937#discussion_r487600790
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
> @@ -96,7 +96,7 @@ in
>            type = types.listOf types.str;
>            default = [];
>            description = ''
> -            Which paths to backup.
> +            Which paths to backup.  May be left empty if pruneOpts is non-empty, in order to create a prune-only job.

Shouldn't it be `types.nullOr (types.listOf type.str)` then?
