From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/borgbackup: Add a persistentTimer option.
Date: Mon, 17 Jan 2022 18:05:27 +0000
Message-ID: <153346.rc786219637@nixpkgs.nixlore.dev>
In-Reply-To: <153346.rc786189486@nixpkgs.nixlore.dev>
References: <153346@nixpkgs.nixlore.dev> <153346.rc786189486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153346#discussion_r786219637
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
> @@ -99,7 +99,17 @@ let
> [...]
> +    };
> +
> +  mkBackupTimers = name: cfg:
> +    nameValuePair "borgbackup-job-${name}" {
> +      description = "BorgBackup job ${name} timer";
> +      timerConfig = {
> +        Persistent = cfg.persistentTimer;
> +        OnCalendar = cfg.startAt;

sorry, but this is my first nixos-option i am doing. I might need some more guidance on how to do that.

could we use something like `(filterAttrs (cfg: cfg.startAt != []) cfg.services)` or what are more fitting functions?

should the filtering be done at line 104? or in 722?
