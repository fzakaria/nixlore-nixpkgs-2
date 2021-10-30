From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] invidious: init
Date: Sat, 30 Oct 2021 13:36:19 +0000
Message-ID: <136993.rc739655267@nixpkgs.nixlore.dev>
In-Reply-To: <136993.rc739638942@nixpkgs.nixlore.dev>
References: <136993@nixpkgs.nixlore.dev> <136993.rc739638942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136993#discussion_r739655267
X-GitHub-Login: sbruder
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

The module takes care of that when a local postgresql database is used. When a TCP postgresql database is used the module can’t set up the database user and database. That part of the test tests the TCP/password connection to postgresql, which is why the script is needed.
