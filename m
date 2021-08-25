From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Keycloak service is broken in recent nixpkgs
Date: Wed, 25 Aug 2021 16:57:33 +0000
Message-ID: <135313.c905710152@nixpkgs.nixlore.dev>
In-Reply-To: <135313@nixpkgs.nixlore.dev>
References: <135313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135313#issuecomment-905710152
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, what @mohe2015 said. If you want to upgrade to the latest PostgreSQL version, however, it's not that hard either. Here is the script I use to perform the upgrade:
```nix
{
  environment.systemPackages =
    let
      mkPostgresUpgradeScript = oldPackage:
        (pkgs.writeScriptBin "upgrade-pg-cluster" ''
          set -eux
          export OLDDATA="/var/lib/postgresql/${oldPackage.psqlSchema}"
          export NEWDATA="${config.services.postgresql.dataDir}"
          export OLDBIN="${oldPackage}/bin"
          export NEWBIN="${config.services.postgresql.package}/bin"

          # Stop the new postgres server and remove all its
          # data. Services may already have created fresh users
          # and databases, which we don't want, since they would
          # conflict with the existing users and databases we're
          # migrating.
          systemctl stop postgresql
          rm -rf "$NEWDATA"

          # Initialize the new database
          sudo -u postgres initdb -U postgres -D "$NEWDATA" ${lib.concatStringsSep " " config.services.postgresql.initdbArgs}

          # Perform the upgrade
          cd $NEWDATA
          sudo -u postgres $NEWBIN/pg_upgrade \
            --old-datadir "$OLDDATA" --new-datadir "$NEWDATA" \
            --old-bindir $OLDBIN --new-bindir $NEWBIN \
            "$@"

          systemctl start postgresql

          sudo -u postgres "$NEWDATA/analyze_new_cluster.sh"
        '');
    in
      [
        (mkPostgresUpgradeScript pkgs.postgresql_11)
      ];
}
```
