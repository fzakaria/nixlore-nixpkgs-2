From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: enable sandbox mode
Date: Sun, 14 Feb 2021 14:14:08 +0000
Message-ID: <113100.rc575815082@nixpkgs.nixlore.dev>
In-Reply-To: <113100.patch.60f74de96f3d@nixpkgs.nixlore.dev>
References: <113100@nixpkgs.nixlore.dev> <113100.patch.60f74de96f3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113100#discussion_r575815082
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -314,6 +314,14 @@ in
> [...]
>  
> +    systemd.tmpfiles.rules = (if groupAccessAvailable then [
> +      "d '${cfg.dataDir}' 0750 postgres postgres - -"
> +      "z '${cfg.dataDir}' 0750 postgres postgres - -"
> +    ] else [
> +      "d '${cfg.dataDir}' 0700 postgres postgres - -"
> +      "z '${cfg.dataDir}' 0700 postgres postgres - -"
> +    ]);

From the `dataDir` description:

```
The data directory for PostgreSQL. If left as the default value
this directory will automatically be created before the PostgreSQL server starts, otherwise
the sysadmin is responsible for ensuring the directory exists with appropriate ownership
and permissions.
```

There are several reasons we shouldn't automatically provision the `dataDir` directory in this module, some of which include:
- current state isn't very reproducible when `dataDir` deviates from the expected value (`/var/lib/postgresql`)... also we don't have the ability to understand what the filesystem looks in order to make the right choices
  - maybe the user has network mounted drives we don't know about
  - maybe the user is using btrfs subvolumes
  - maybe something else you never considered
- modules make too many assumptions about `dataDir`, resulting in various permissions issues:
  - https://github.com/NixOS/nixpkgs/issues/80827
  - https://github.com/NixOS/nixpkgs/issues/81910
  - https://discourse.nixos.org/t/nixpkgs-policy-as-for-systemd-prestart-setup-scripts-vs-systemd-tmpfiles/5839/7
- when given arbitrary paths `systemd.tmpfiles.rules` generally doesn't behave as most users would expect
  - `[ "d /a foo foo" "d /a/b/c foo foo" ]` produces an error (rightfully so) because `/a/b` would be owned by `root:root`

If `dataDir` is left default then these rules are redundant and might cause problems. If the user specifies something other than the default then you're making too many assumptions. Remember that `tmpfile` rules are executed **very** early in system activation.

Please don't include these `tmpfiles` rules.
