From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/borgbackup: Add a persistentTimer option.
Date: Tue, 18 Jan 2022 11:54:20 +0000
Message-ID: <153346.rc786677637@nixpkgs.nixlore.dev>
In-Reply-To: <153346.rc786673137@nixpkgs.nixlore.dev>
References: <153346@nixpkgs.nixlore.dev> <153346.rc786673137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153346#discussion_r786677637
X-GitHub-Login: Stunkymonkey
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

thanks for taking so much time. initially i just wanted to have a persistent method, but i fell this is going into a very good direction.
