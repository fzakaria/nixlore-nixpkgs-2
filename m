From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: add upgradeFrom option to upgrade from an old postgresql version
Date: Tue, 18 Mar 2025 09:54:27 +0000
Message-ID: <129285.c2732413927@nixpkgs.nixlore.dev>
In-Reply-To: <129285@nixpkgs.nixlore.dev>
References: <129285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129285#issuecomment-2732413927
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see some people suggest creating backups first. I don't think creating backups is really necessary before the upgrade since the option `services.postgresql.dataDir` is set to `"/var/lib/postgresql/${config.services.postgresql.package.psqlSchema}"` by default, ensuring that new versions don't override the data of old versions. The only reason I see for creating backups is to protect against disk failure, just like during regular operation.

Currently the migration is not at all straightforward if the user specified `services.postgresql.initialScript`, `services.postgresql.ensureUsers` or `services.postgresql.ensureDatabases` in their NixOS configuration. Migrating requires a complicated dance where the user has to:
- Comment out any of the above options in their configuration
- Specify a newer database version in their config
- Disable any services using the database in their config
- Rebuild their system
- Stop the postgresql service
- Perform the actual upgrade
- Start the postgresql service
- Undo the modifications to the NixOS configuration
- Rebuild their system again
- (please tell me if I forgot any steps)

I think this PR would greatly simplify this process.

When I was doing the migration, I also [fixed any collation version mismatches](https://wiki.nixos.org/wiki/PostgreSQL#WARNING:_database_.22XXX.22_has_a_collation_version_mismatch) and executed `sudo -u postgres /run/current-system/sw/bin/vacuumdb --all --analyze-in-stages` like `pg_upgrade` suggested.
