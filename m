From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests/postgresql-wal-receiver: Port to Python
Date: Wed, 26 Aug 2020 14:25:00 +0000
Message-ID: <96349.rc477342711@nixpkgs.nixlore.dev>
In-Reply-To: <96349.patch.ead6de5d3d71@nixpkgs.nixlore.dev>
References: <96349@nixpkgs.nixlore.dev> <96349.patch.ead6de5d3d71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96349#discussion_r477342711
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/postgresql-wal-receiver.nix b/nixos/tests/postgresql-wal-receiver.nix
> @@ -1,103 +1,116 @@
> [...]
> -      $machine->succeed('cp ${recoveryFile}/* ${postgresqlDataDir}/ && chmod 666 ${postgresqlDataDir}/recovery*');
> +          # prepare WAL and recovery
> +          machine.succeed("chmod a+rX -R ${walBackupDir}")
> +          machine.execute(
> +              "for part in ${walBackupDir}/*.partial; do mv $part ''${part%%.*}; done"
> +          )  # make use of partial segments too
> +          machine.succeed(
> +              "cp ${recoveryFile}/* ${postgresqlDataDir}/ && chmod 666 ${postgresqlDataDir}/recovery*"

this needs to be updated.
