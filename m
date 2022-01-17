From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/borgbackup: Add a persistentTimer option.
Date: Mon, 17 Jan 2022 18:12:05 +0000
Message-ID: <153346.rc786222549@nixpkgs.nixlore.dev>
In-Reply-To: <153346.rc786189486@nixpkgs.nixlore.dev>
References: <153346@nixpkgs.nixlore.dev> <153346.rc786189486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153346#discussion_r786222549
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

you could filter in either place, but in 722 it makes for a definition that's a bit easier to understand. in 104 you'd have to wrap the value in a `mkIf (cfg.startAt != [])`, which looks really odd and like spooky action at a distance :) in 722 it'd just be changing `jobs` to `(filterAttrs (cfg: cfg.startAt != []) jobs)`, which seems preferrable for clarity of what happens.
