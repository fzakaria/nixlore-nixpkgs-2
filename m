From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/borgbackup: change --prefix to --glob-archives
Date: Sat, 10 Dec 2022 15:29:32 +0000
Message-ID: <204976.rc1045098688@nixpkgs.nixlore.dev>
In-Reply-To: <204976.patch.75e0609a001e@nixpkgs.nixlore.dev>
References: <204976@nixpkgs.nixlore.dev> <204976.patch.75e0609a001e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204976#discussion_r1045098688
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
> @@ -58,7 +58,7 @@ let
>    '' + optionalString (cfg.prune.keep != { }) ''
>      borg prune $extraArgs \
>        ${mkKeepArgs cfg} \
> -      ${optionalString (cfg.prune.prefix != null) "--prefix ${escapeShellArg cfg.prune.prefix} \\"}
> +      ${optionalString (cfg.prune.prefix != null) "--glob-archives ${escapeShellArg "${cfg.prune.prefix}*"} \\"}

```suggestion
      ${optionalString (cfg.prune.prefix != null) "--glob-archives ${escapeShellArg "${cfg.prune.prefix}*"}"} \
```

That way we don't fail when `prune.prefix` is `null` and `extraPruneArgs` is set.
