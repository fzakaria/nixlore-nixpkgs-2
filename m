From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests/postgresql-wal-receiver: Port to Python
Date: Wed, 26 Aug 2020 14:25:03 +0000
Message-ID: <96349.rc477342754@nixpkgs.nixlore.dev>
In-Reply-To: <96349.patch.ead6de5d3d71@nixpkgs.nixlore.dev>
References: <96349@nixpkgs.nixlore.dev> <96349.patch.ead6de5d3d71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96349#discussion_r477342754
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/postgresql-wal-receiver.nix b/nixos/tests/postgresql-wal-receiver.nix
> @@ -1,103 +1,116 @@
> [...]
> +          machine.systemctl("stop postgresql-wal-receiver-main")
> +          machine.succeed("rm -r ${postgresqlDataDir}/{base,global,pg_*}")
>  
> -      # restore the base backup
> -      $machine->succeed('cp -r ${baseBackupDir}/* ${postgresqlDataDir} && chown postgres:postgres -R ${postgresqlDataDir}');
> +          # restore the base backup
> +          machine.succeed(
> +              "cp -r ${baseBackupDir}/* ${postgresqlDataDir} && chown postgres:postgres -R ${postgresqlDataDir}"

this needs to be updated.
