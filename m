From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pgadmin4-desktopmode: init at 6.19, pgadmin4: simplify tests
Date: Tue, 07 Feb 2023 13:14:12 +0000
Message-ID: <215110.rc1098644122@nixpkgs.nixlore.dev>
In-Reply-To: <215110.patch.a380674d85f4@nixpkgs.nixlore.dev>
References: <215110@nixpkgs.nixlore.dev> <215110.patch.a380674d85f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215110#discussion_r1098644122
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/pgadmin/default.nix b/pkgs/tools/admin/pgadmin/default.nix
> @@ -200,23 +157,112 @@ pythonPackages.buildPythonApplication rec {
> [...]
> -    description = "Administration and development platform for PostgreSQL";
> +    description = "Administration and development platform for PostgreSQL${optionalString (!server-mode) ". Desktop Mode"}";
> +    longDescription = ''
> +      pgAdmin 4 is designed to meet the needs of both novice and experienced Postgres users alike,
> +      providing a powerful graphical interface that simplifies the creation, maintenance and use of database objects.
> +      ${optionalString (server-mode) ''
> +      This version is build with SERVER_MODE set to True (the default). It will require access to `/var/lib/pgadmin`
> +      and `/var/log/pgadmin`. This is the default version for the nixOS module `services.pgadmin`.

Nitpick: NixOS
