From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Dolibarr
Date: Sun, 04 Sep 2022 16:30:03 +0000
Message-ID: <185258.rc962339667@nixpkgs.nixlore.dev>
In-Reply-To: <185258.patch.d3a8f120f509@nixpkgs.nixlore.dev>
References: <185258@nixpkgs.nixlore.dev> <185258.patch.d3a8f120f509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185258#discussion_r962339667
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/dolibarr.nix b/nixos/tests/dolibarr.nix
> @@ -0,0 +1,113 @@
> [...]
> +    )
> +    machine.succeed(
> +      "echo 'SHOW DATABASES;' | mysql --defaults-extra-file=${mysqlCreds} -u dolibarr -N >&2"
> +    )
> +    machine.succeed("cat /etc/dolibarr/conf.php >&2")
> +    machine.succeed("auto-install-dolibarr >&2")
> +    machine.succeed("${pkgs.mariadb}/bin/mysqldump -u root dolibarr > /tmp/dolibarr-db.sql")
> +    machine.copy_from_vm("/tmp/dolibarr-db.sql")

Why do we dump this sql file? What do we do with it?
