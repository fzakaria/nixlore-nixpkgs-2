From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] services.postgresql: Allow configuration of user roles in ensureUser
Date: Wed, 23 Nov 2022 15:52:15 +0000
Message-ID: <200724.rc1030610302@nixpkgs.nixlore.dev>
In-Reply-To: <200724.patch.146620355f78@nixpkgs.nixlore.dev>
References: <200724@nixpkgs.nixlore.dev> <200724.patch.146620355f78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200724#discussion_r1030610302
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/postgresql.nix b/nixos/tests/postgresql.nix
> @@ -130,8 +130,113 @@ let
> [...]
> +          assert clauses['rolinherit'], 'expected user with clauses to have inherit clause'
> +          assert clauses['rolcreaterole'], 'expected user with clauses to have create role clause'
> +          assert clauses['rolcreatedb'], 'expected user with clauses to have create db clause'
> +          assert clauses['rolcanlogin'], 'expected user with clauses to have login clause'
> +          assert clauses['rolreplication'], 'expected user with clauses to have replication clause'
> +          assert clauses['rolbypassrls'], 'expected user with clauses to have bypassrls clause'
> +
> +      with subtest("All user permissions default to false when ensureClauses is not provided"):

This is the default for NixOS admins who are unaware of this new feature, so it'd be a breaking change to remove all clauses. I think the `bool` types need to be `nullOr bool`, to represent "leave as is" with `null`.
Then change the defaults to `null`, or perhaps add a new option so the defaults can be `if config.services.postgresql.declarativeRoleClauses then false else null`?
