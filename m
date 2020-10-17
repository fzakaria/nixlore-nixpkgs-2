From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: run ExecStartPost as an unprivileged user
Date: Sat, 17 Oct 2020 18:57:01 +0000
Message-ID: <95294.rc506973116@nixpkgs.nixlore.dev>
In-Reply-To: <95294.patch.8e045b42fd90@nixpkgs.nixlore.dev>
References: <95294@nixpkgs.nixlore.dev> <95294.patch.8e045b42fd90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95294#discussion_r506973116
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -225,14 +225,15 @@ in
>            Contents of the <filename>recovery.conf</filename> file.
>          '';
>        };
> +
>        superUser = mkOption {
>          type = types.str;
> -        default= if versionAtLeast config.system.stateVersion "17.09" then "postgres" else "root";
> +        default = "postgres";

This breaks systems (like hydra.nixos.org) that use `root` as the superuser. Starting `postgresql` fails with
```
Oct 17 20:50:45 haumea postgres[19691]: [19691] FATAL:  role "postgres" does not exist
Oct 17 20:50:45 haumea postgres[19694]: [19694] FATAL:  role "postgres" does not exist
Oct 17 20:50:45 haumea postgres[19698]: [19698] FATAL:  role "postgres" does not exist
Oct 17 20:50:45 haumea systemd[1]: postgresql.service: start-post operation timed out. Terminating.
Oct 17 20:50:45 haumea postgres[6462]: [6462] LOG:  received fast shutdown request
Oct 17 20:50:45 haumea postgres[6462]: [6462] LOG:  aborting any active transactions
Oct 17 20:50:45 haumea postgres[7740]: [7740] FATAL:  terminating connection due to administrator command
Oct 17 20:50:45 haumea postgres[6462]: [6462] LOG:  background worker "logical replication launcher" (PID 6471) exited with exit code 1
Oct 17 20:50:45 haumea postgres[6466]: [6466] LOG:  shutting down
Oct 17 20:50:45 haumea postgres[6462]: [6462] LOG:  database system is shut down
```
and since this option is marked as `readOnly`, I can't even override it.
