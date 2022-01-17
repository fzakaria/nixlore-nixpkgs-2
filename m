From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/borgbackup: Add a persistentTimer option.
Date: Mon, 17 Jan 2022 17:18:06 +0000
Message-ID: <153346.rc786189486@nixpkgs.nixlore.dev>
In-Reply-To: <153346.patch.7caa6f4de48a@nixpkgs.nixlore.dev>
References: <153346@nixpkgs.nixlore.dev> <153346.patch.7caa6f4de48a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153346#discussion_r786189486
X-GitHub-Login: pennae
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

sorry to be at this again, but having tested a few things locally this no longer looks correct. systemd refuses timer units with no triggers (which could happen if `startAt == []`, which is totally valid). we should probably generate a timer unit only for backup jobs that have `startAt != []`. :slightly_frowning_face:
