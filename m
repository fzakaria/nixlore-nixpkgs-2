From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hedgedoc: refactor to reduce option count
Date: Mon, 24 Jul 2023 21:11:35 +0000
Message-ID: <244941.rc1272760793@nixpkgs.nixlore.dev>
In-Reply-To: <244941.rc1272673700@nixpkgs.nixlore.dev>
References: <244941@nixpkgs.nixlore.dev> <244941.rc1272673700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244941#discussion_r1272760793
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/hedgedoc.nix b/nixos/tests/hedgedoc.nix
> @@ -8,20 +8,22 @@ import ./make-test-python.nix ({ pkgs, lib, ... }:
> [...]
>            enable = true;
> -          settings.dbURL = "postgres://hedgedoc:\${DB_PASSWORD}@localhost:5432/hedgedocdb";
> +          settings.db = {
> +            dialect = "postgres";
> +            user = "hedgedoc";
> +            password = "\${DB_PASSWORD}";
> +            host = "localhost";
> +            port = 5432;

I've split it into two.
