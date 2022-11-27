From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] services.postgresql: Allow configuration of user roles in ensureUser
Date: Sun, 27 Nov 2022 11:53:45 +0000
Message-ID: <200724.rc1032917259@nixpkgs.nixlore.dev>
In-Reply-To: <200724.patch.146620355f78@nixpkgs.nixlore.dev>
References: <200724@nixpkgs.nixlore.dev> <200724.patch.146620355f78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200724#discussion_r1032917259
X-GitHub-Login: roberth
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

Why not use a `''`-string?
