From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] invidious: init
Date: Sat, 30 Oct 2021 10:56:00 +0000
Message-ID: <136993.rc739638942@nixpkgs.nixlore.dev>
In-Reply-To: <136993.patch.fa0bfdbe0906@nixpkgs.nixlore.dev>
References: <136993@nixpkgs.nixlore.dev> <136993.patch.fa0bfdbe0906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136993#discussion_r739638942
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/invidious.nix b/nixos/tests/invidious.nix
> @@ -0,0 +1,81 @@
> [...]
> +            inherit (config.services.invidious.settings.db) dbname user;
> +          in
> +          {
> +            enable = true;
> +            initialScript = pkgs.writeText "init-postgres-with-password" ''
> +              CREATE USER kemal WITH PASSWORD 'correct horse battery staple';
> +              CREATE DATABASE invidious;
> +              GRANT ALL PRIVILEGES ON DATABASE invidious TO kemal;

Isn't all this supposed to be done automatically by the module?
