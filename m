From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite3-to-mysql: init at 1.4.16
Date: Tue, 15 Nov 2022 22:34:59 +0000
Message-ID: <201060.rc1023323782@nixpkgs.nixlore.dev>
In-Reply-To: <201060.patch.ba3f3b73ad1a@nixpkgs.nixlore.dev>
References: <201060@nixpkgs.nixlore.dev> <201060.patch.ba3f3b73ad1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201060#discussion_r1023323782
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/sqlite3-to-mysql.nix b/nixos/tests/sqlite3-to-mysql.nix
> @@ -0,0 +1,65 @@
> [...]
> +         "sqlite3mysql --version | grep ${pkgs.sqlite3-to-mysql.version}"
> +    )
> +
> +    # invalid_database_name: assert '1045 (28000): Access denied' in "1044 (42000): Access denied [...]
> +    # invalid_database_user: does not return non-zero exit for some reason
> +    # test_version: has problems importing sqlite3_to_mysql and determining the version
> +    machine.succeed(
> +         "cd ${pkgs.sqlite3-to-mysql.src} \

Can we use pytestCheckHook here?
