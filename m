From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/borgbackup: Add a persistentTimer option.
Date: Mon, 17 Jan 2022 22:10:34 +0000
Message-ID: <153346.rc786309992@nixpkgs.nixlore.dev>
In-Reply-To: <153346.rc786291465@nixpkgs.nixlore.dev>
References: <153346@nixpkgs.nixlore.dev> <153346.rc786291465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153346#discussion_r786309992
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
> @@ -695,6 +718,10 @@ in {
>          # A repo named "foo" is mapped to systemd.services.borgbackup-repo-foo
>          // mapAttrs' mkRepoService repos;
>  
> +      # A job named "foo" is mapped to systemd.timers.borgbackup-job-foo
> +      # only generate the timer if interval (startAt) is set
> +      systemd.timers = mapAttrs' mkBackupTimers (filterAttrs (cfg: cfg.startAt != []) jobs);

we mistyped the suggestion at first and deleted it almost immediately, looks like you applied that wrong one. we tested locally with this one and it worked out :)
