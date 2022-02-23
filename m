From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pgadmin4: init
Date: Wed, 23 Feb 2022 16:12:59 +0000
Message-ID: <161521.rc813063667@nixpkgs.nixlore.dev>
In-Reply-To: <161521.rc813026709@nixpkgs.nixlore.dev>
References: <161521@nixpkgs.nixlore.dev> <161521.rc813026709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161521#discussion_r813063667
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/admin/pgadmin4.nix b/nixos/modules/services/admin/pgadmin4.nix
> @@ -0,0 +1,106 @@
> [...]
> +        (
> +          # Email address:
> +          echo ${escapeShellArg cfg.initialEmail}
> +          # Password:
> +          echo ${escapeShellArg cfg.initialPassword}
> +          # Retype password:
> +          echo ${escapeShellArg cfg.initialPassword}
> +        ) | ${pkg}/bin/pgadmin4-setup

Seems to still prompt, even tho it clearly logs server mode. Anything I missed?

```
Feb 23 16:11:56 pgadmin pgadmin4[424574]: NOTE: Configuring authentication for SERVER mode.
Feb 23 16:11:56 pgadmin pgadmin4[424574]: Enter the email address and password to use for the initial pgAdmin user account:
Feb 23 16:11:56 pgadmin pgadmin4[424574]: Email address: 2022-02-23 16:11:56,518: ERROR        pgadmin:        Exception in database migration.
Feb 23 16:11:56 pgadmin pgadmin4[424574]: NOTE: Configuring authentication for SERVER mode.
Feb 23 16:11:56 pgadmin pgadmin4[424574]: Enter the email address and password to use for the initial pgAdmin user account:
Feb 23 16:11:56 pgadmin pgadmin4[424574]: Email address: 2022-02-23 16:11:56,556: ERROR        pgadmin:        Database migration failed
Feb 23 16:11:56 pgadmin pgadmin4[424574]: 2022-02-23 16:11:56,558: ERROR        pgadmin:        Traceback (most recent call last):
```
