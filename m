From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.pgvector: init at 0.1.8
Date: Thu, 29 Jun 2023 14:09:03 +0000
Message-ID: <240361.rc1246675961@nixpkgs.nixlore.dev>
In-Reply-To: <240361.rc1246518600@nixpkgs.nixlore.dev>
References: <240361@nixpkgs.nixlore.dev> <240361.rc1246518600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240361#discussion_r1246675961
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pgvector/default.nix b/pkgs/development/python-modules/pgvector/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  env = {
> +    PGDATABASE = "pgvector_python_test";
> +    postgresqlEnableTCP = 1;
> +    postgresqlTestUserOptions = "LOGIN SUPERUSER";
> +  };
> +
> +  # tests rely on network sandbox which is not available on darwin
> +  doCheck = stdenv.isLinux;

Thanks.
Actually, the test passed without this variable.
I set [postgresqlEnableTCP](https://nixos.org/manual/nixpkgs/stable/#sec-postgresqlTestHook-tcp) and thought it was not available in darwin.
