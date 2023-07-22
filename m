From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: add `upgradeFrom` option
Date: Sat, 22 Jul 2023 13:03:36 +0000
Message-ID: <237838.rc1271294182@nixpkgs.nixlore.dev>
In-Reply-To: <237838.patch.73f69a43198d@nixpkgs.nixlore.dev>
References: <237838@nixpkgs.nixlore.dev> <237838.patch.73f69a43198d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237838#discussion_r1271294182
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/postgresql-upgrade.nix b/nixos/tests/postgresql-upgrade.nix
> @@ -0,0 +1,144 @@
> [...]
> +          package = start;
> +
> +          dataDir = "/var/lib/postgresql/${start.psqlSchema}";
> +
> +          ensureDatabases = [ "testdb" ];
> +        };
> +      };
> +      end = {

For different configurations of the same host you can use specialisations instead.
