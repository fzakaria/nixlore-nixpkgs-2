From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/borgbackup: Add a persistentTimer option.
Date: Tue, 18 Jan 2022 11:48:03 +0000
Message-ID: <153346.rc786673137@nixpkgs.nixlore.dev>
In-Reply-To: <153346.patch.7caa6f4de48a@nixpkgs.nixlore.dev>
References: <153346@nixpkgs.nixlore.dev> <153346.patch.7caa6f4de48a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153346#discussion_r786673137
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
> @@ -99,7 +99,17 @@ let
> [...]
>          inherit (cfg) extraArgs extraInitArgs extraCreateArgs extraPruneArgs;
>        } // (mkPassEnv cfg) // cfg.environment;
> -      inherit (cfg) startAt;
> +    };
> +
> +  mkBackupTimers = name: cfg:
> +    nameValuePair "borgbackup-job-${name}" {
> +      description = "BorgBackup job ${name} timer";

timers are correct now but aren't started automatically anymore :( gosh i hate computers sometimes, moving this one line was such a bad idea on the effort vs usefulness scale, so sorry for all the trouble :sweat: 
```suggestion
      description = "BorgBackup job ${name} timer";
      wantedBy = [ "timers.target" ];
```
