From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/borgbackup: change --prefix to --glob-archives
Date: Sat, 10 Dec 2022 15:45:22 +0000
Message-ID: <204976.rc1045100455@nixpkgs.nixlore.dev>
In-Reply-To: <204976.rc1045098688@nixpkgs.nixlore.dev>
References: <204976@nixpkgs.nixlore.dev> <204976.rc1045098688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204976#discussion_r1045100455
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

The precise situation where this is a problem is when `prune.prefix == null && extraPruneArgs != ""`.

With the backslash inside the optional string, the generated command looks like this:
```sh
echo borg create \
  
  extra args
```
and running it results in
```
borg create
script: line 3: extra: command not found
```

With the backslash on the outside, the generated command looks like this:
```sh
echo borg create \
  \
  extra args
```
and running it results in
```
borg create extra args
```

This doesn't have anything to do with your change, just an improvement. I'll take responsibility for it and just commit it and merge.
