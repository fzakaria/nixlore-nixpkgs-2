From: "JonathanLorimer" <JonathanLorimer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] services.postgresql: Allow configuration of user roles in ensureUser
Date: Thu, 24 Nov 2022 02:31:04 +0000
Message-ID: <200724.rc1031003653@nixpkgs.nixlore.dev>
In-Reply-To: <200724.rc1030610302@nixpkgs.nixlore.dev>
References: <200724@nixpkgs.nixlore.dev> <200724.rc1030610302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200724#discussion_r1031003653
X-GitHub-Login: JonathanLorimer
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

Oh yeah, great point. I will try to get to this next week when I have some time. Thanks for all the direction on this.
