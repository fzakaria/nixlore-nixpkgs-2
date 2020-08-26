From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests/postgresql-wal-receiver: Port to Python
Date: Wed, 26 Aug 2020 14:23:59 +0000
Message-ID: <96349.rc477341911@nixpkgs.nixlore.dev>
In-Reply-To: <96349.patch.ead6de5d3d71@nixpkgs.nixlore.dev>
References: <96349@nixpkgs.nixlore.dev> <96349.patch.ead6de5d3d71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96349#discussion_r477341911
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/postgresql-wal-receiver.nix b/nixos/tests/postgresql-wal-receiver.nix
> @@ -1,103 +1,116 @@
> [...]
> -  baseBackupDir = "/tmp/pg_basebackup";
> -  walBackupDir = "/tmp/pg_wal";
> -  atLeast12 = versionAtLeast postgresqlPackage.version "12.0";
> -  restoreCommand = ''
> -    restore_command = 'cp ${walBackupDir}/%f %p'
> -  '';
> +        pkg = pkgs."${postgresqlPackage}";
> +        postgresqlDataDir = "/var/db/postgresql/${lib.versions.major pkg.version}";

did you forget removing this?
