From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/borgbackup: change --prefix to --glob-archives
Date: Sat, 10 Dec 2022 15:39:01 +0000
Message-ID: <204976.rc1045099674@nixpkgs.nixlore.dev>
In-Reply-To: <204976.rc1045098688@nixpkgs.nixlore.dev>
References: <204976@nixpkgs.nixlore.dev> <204976.rc1045098688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204976#discussion_r1045099674
X-GitHub-Login: bjornfor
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

To be honest, I don't understand what happens at the end of that line, nor why your suggestion improves things. (And isn't prefix == null already handled?)

Are these changes you think need to be done as part of the "change --prefix to --glob-archives" commit or improvements you'd like to have, that can be done as follow up?

Sorry, I don't have brain cycles left... unless this causes regressions I suggest to land as-is, and people can make improvements on top of master?
