From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restic: allow prune without backup
Date: Mon, 14 Sep 2020 00:34:28 +0000
Message-ID: <97937.rc487599430@nixpkgs.nixlore.dev>
In-Reply-To: <97937.patch.e0fd0c431506@nixpkgs.nixlore.dev>
References: <97937@nixpkgs.nixlore.dev> <97937.patch.e0fd0c431506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97937#discussion_r487599430
X-GitHub-Login: cole-h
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

It'd be better if it was `null`, instead of an empty string, IMHO. I think that better communicates that there will be no backup run.

`types.listOf (types.nullOr types.str)`
