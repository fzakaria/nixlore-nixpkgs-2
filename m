From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hedgedoc: refactor to reduce option count
Date: Mon, 24 Jul 2023 20:54:23 +0000
Message-ID: <244941.rc1272746206@nixpkgs.nixlore.dev>
In-Reply-To: <244941.rc1272673700@nixpkgs.nixlore.dev>
References: <244941@nixpkgs.nixlore.dev> <244941.rc1272673700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244941#discussion_r1272746206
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

Could we do one of both? This test saved me from a bug I accidentally created while working on the module that would only appear for the localhost tcp socket.
