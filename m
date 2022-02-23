From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pgadmin4: init
Date: Wed, 23 Feb 2022 15:39:12 +0000
Message-ID: <161521.rc813026709@nixpkgs.nixlore.dev>
In-Reply-To: <161521.r891271702@nixpkgs.nixlore.dev>
References: <161521@nixpkgs.nixlore.dev> <161521.r891271702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161521#discussion_r813026709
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

the pgadmin4-setup doesn't get used in pgAdmin Server edition (the default). https://github.com/postgres/pgadmin4#configuring-the-python-environment 

> Whilst it is possible to automatically run setup in desktop mode by running the runtime, that will not work in server mode as the runtime doesn't allow command line interaction with the setup program.

I wouldn't use any password / or Email (even initial ones) for pgAdmin4 and let it do its thing (meaning on startup it detects an empty directory and prompts the user on first login for credentials)
