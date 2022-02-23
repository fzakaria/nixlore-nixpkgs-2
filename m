From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pgadmin4: init
Date: Wed, 23 Feb 2022 17:41:24 +0000
Message-ID: <161521.rc813150757@nixpkgs.nixlore.dev>
In-Reply-To: <161521.rc813026709@nixpkgs.nixlore.dev>
References: <161521@nixpkgs.nixlore.dev> <161521.rc813026709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161521#discussion_r813150757
X-GitHub-Login: gador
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

> I wasn't running setup.py in this case, just pgadmin4. And that triggered it.

Nevermind. I just deleted my `/var/lib/pgadmin` directory and started pgadmin4, which did the same as for you: It prompted for my initial email and password settings. 

It seems it prompts for email and password interactively without the option to programatically  set it:

> The initial setup of the configuration database is interactive in server mode, and non-interactive in desktop mode.
(from https://github.com/postgres/pgadmin4#configuring-the-python-environment)
