From: "JonathanLorimer" <JonathanLorimer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] services.postgresql: Allow configuration of user roles in ensureUser
Date: Mon, 28 Nov 2022 14:37:52 +0000
Message-ID: <200724.rc1033624902@nixpkgs.nixlore.dev>
In-Reply-To: <200724.rc1032917259@nixpkgs.nixlore.dev>
References: <200724@nixpkgs.nixlore.dev> <200724.rc1032917259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200724#discussion_r1033624902
X-GitHub-Login: JonathanLorimer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/postgresql.nix b/nixos/tests/postgresql.nix
> @@ -130,8 +130,95 @@ let
> [...]
> +            "rolcreatedb,"
> +            "rolcanlogin,"
> +            "rolreplication,"
> +            "rolbypassrls"
> +          "FROM pg_roles"
> +          "WHERE rolname = '${user}'"
> +          ") row;"
> +        ];

Because commands passed to psql via the `-c` command need to be on a single line I am pretty sure.
