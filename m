From: "fleimgruber" <fleimgruber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Akonadi server not starting anymore
Date: Sun, 17 Jul 2022 10:17:32 +0000
Message-ID: <181832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181832
X-GitHub-Login: fleimgruber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A previously working akonadi server does not start anymore after reboot.

### Steps To Reproduce
1. akonadictl start --verbose

### Expected behavior
Akonadi server starts up cleanly.

### Actual behavior
This is the output of `akonadictl start --verbose`

```
org.kde.pim.akonadictl: Starting Akonadi Server...
org.kde.pim.akonadictl:    done.
Connecting to deprecated signal QDBusConnectionInterface::serviceOwnerChanged(QString,QString,QString)
org.kde.pim.akonadiserver: Starting up the Akonadi Server...
org.kde.pim.akonadiserver: Found mysql_install_db:  "/nix/store/rwjkcmlknikrz9yb3l30293nlzsdc81h-mariadb-server-10.6.8/bin/mysql_install_db"
org.kde.pim.akonadiserver: Found mysqlcheck:  "/nix/store/rwjkcmlknikrz9yb3l30293nlzsdc81h-mariadb-server-10.6.8/bin/mysqlcheck"
org.kde.pim.akonadiserver: Using mysqld: "/nix/store/rwjkcmlknikrz9yb3l30293nlzsdc81h-mariadb-server-10.6.8/bin/mysqld"
org.kde.pim.akonadiserver: mysqld reports version 10.6.8 (MariaDB)
org.kde.pim.akonadiserver: Found a mysqld pid file, checking whether the server is still running...
org.kde.pim.akonadiserver: No mysqld process with specified PID is running. Removing the pidfile and starting a new instance...
org.kde.pim.akonadiserver: Executing: "/nix/store/rwjkcmlknikrz9yb3l30293nlzsdc81h-mariadb-server-10.6.8/bin/mysqld" "--defaults-file=/home/fps/.local/share/akonadi/mysql.conf --datadir=/home/fps/.local/share/akonadi/db_data/ --socket=/run/user/1000/akonadi/mysql.socket --pid-file=/run/user/1000/akonadi/mysql.pid"
org.kde.pim.akonadiserver: Executing:  "/nix/store/rwjkcmlknikrz9yb3l30293nlzsdc81h-mariadb-server-10.6.8/bin/mysqlcheck" "--defaults-file=/home/fps/.local/share/akonadi/mysql.conf --check-upgrade --auto-repair --socket=/run/user/1000/akonadi/mysql.socket akonadi"
akonadi.collectionattributetable
Error    : Table 'akonadi.collectionattributetable' doesn't exist in engine
status   : Operation failed
akonadi.collectionmimetyperelation
Error    : Table 'akonadi.collectionmimetyperelation' doesn't exist in engine
status   : Operation failed
akonadi.collectionpimitemrelation
Error    : Table 'akonadi.collectionpimitemrelation' doesn't exist in engine
status   : Operation failed
akonadi.collectiontable
Error    : Table 'akonadi.collectiontable' doesn't exist in engine
status   : Operation failed
akonadi.flagtable
Error    : Table 'akonadi.flagtable' doesn't exist in engine
status   : Operation failed
akonadi.mimetypetable
Error    : Table 'akonadi.mimetypetable' doesn't exist in engine
status   : Operation failed
akonadi.parttypetable
Error    : Table 'akonadi.parttypetable' doesn't exist in engine
status   : Operation failed
akonadi.pimitemflagrelation
Error    : Table 'akonadi.pimitemflagrelation' doesn't exist in engine
status   : Operation failed
akonadi.pimitemtable
Error    : Table 'akonadi.pimitemtable' doesn't exist in engine
status   : Operation failed
akonadi.pimitemtagrelation
Error    : Table 'akonadi.pimitemtagrelation' doesn't exist in engine
status   : Operation failed
akonadi.relationtable
Error    : Table 'akonadi.relationtable' doesn't exist in engine
status   : Operation failed
akonadi.relationtypetable
Error    : Table 'akonadi.relationtypetable' doesn't exist in engine
status   : Operation failed
akonadi.resourcetable
Error    : Table 'akonadi.resourcetable' doesn't exist in engine
status   : Operation failed
akonadi.tagattributetable
Error    : Table 'akonadi.tagattributetable' doesn't exist in engine
status   : Operation failed
akonadi.tagremoteidresourcerelationtable
Error    : Table 'akonadi.tagremoteidresourcerelationtable' doesn't exist in engine
status   : Operation failed
akonadi.tagtable
Error    : Table 'akonadi.tagtable' doesn't exist in engine
status   : Operation failed
akonadi.tagtypetable
Error    : Table 'akonadi.tagtypetable' doesn't exist in engine
status   : Operation failed

Repairing tables
akonadi.collectionattributetable
Error    : Table 'akonadi.collectionattributetable' doesn't exist in engine
status   : Operation failed
akonadi.collectionmimetyperelation
Error    : Table 'akonadi.collectionmimetyperelation' doesn't exist in engine
status   : Operation failed
akonadi.collectionpimitemrelation
Error    : Table 'akonadi.collectionpimitemrelation' doesn't exist in engine
status   : Operation failed
akonadi.collectiontable
Error    : Table 'akonadi.collectiontable' doesn't exist in engine
status   : Operation failed
akonadi.flagtable
Error    : Table 'akonadi.flagtable' doesn't exist in engine
status   : Operation failed
akonadi.mimetypetable
Error    : Table 'akonadi.mimetypetable' doesn't exist in engine
status   : Operation failed
akonadi.parttypetable
Error    : Table 'akonadi.parttypetable' doesn't exist in engine
status   : Operation failed
akonadi.pimitemflagrelation
Error    : Table 'akonadi.pimitemflagrelation' doesn't exist in engine
status   : Operation failed
akonadi.pimitemtable
Error    : Table 'akonadi.pimitemtable' doesn't exist in engine
status   : Operation failed
akonadi.pimitemtagrelation
Error    : Table 'akonadi.pimitemtagrelation' doesn't exist in engine
status   : Operation failed
akonadi.relationtable
Error    : Table 'akonadi.relationtable' doesn't exist in engine
status   : Operation failed
akonadi.relationtypetable
Error    : Table 'akonadi.relationtypetable' doesn't exist in engine
status   : Operation failed
akonadi.resourcetable
Error    : Table 'akonadi.resourcetable' doesn't exist in engine
status   : Operation failed
akonadi.tagattributetable
Error    : Table 'akonadi.tagattributetable' doesn't exist in engine
status   : Operation failed
akonadi.tagremoteidresourcerelationtable
Error    : Table 'akonadi.tagremoteidresourcerelationtable' doesn't exist in engine
status   : Operation failed
akonadi.tagtable
Error    : Table 'akonadi.tagtable' doesn't exist in engine
status   : Operation failed
akonadi.tagtypetable
Error    : Table 'akonadi.tagtypetable' doesn't exist in engine
status   : Operation failed
org.kde.pim.akonadiserver: MySQL version OK (required "5.1" , available "10.6" )
org.kde.pim.akonadiserver: Database "akonadi" opened using driver "QMYSQL"
org.kde.pim.akonadiserver: Running DB initializer
org.kde.pim.akonadiserver: checking table  "SchemaVersionTable"
org.kde.pim.akonadiserver: "CREATE TABLE SchemaVersionTable (version INTEGER NOT NULL DEFAULT 0, generation INTEGER NOT NULL DEFAULT 0)  COLLATE=utf8_general_ci DEFAULT CHARSET=utf8"
org.kde.pim.akonadiserver: "\nSql error: Can't create table `akonadi`.`schemaversiontable` (errno: 184 \"Tablespace already exists\") QMYSQL: Unable to execute query\nQuery: CREATE TABLE SchemaVersionTable (version INTEGER NOT NULL DEFAULT 0, generation INTEGER NOT NULL DEFAULT 0)  COLLATE=utf8_general_ci DEFAULT CHARSET=utf8"
org.kde.pim.akonadiserver: Unable to initialize database.
org.kde.pim.akonadiserver: terminating connection threads
org.kde.pim.akonadiserver: terminating service threads
org.kde.pim.akonadiserver: stopping db process
org.kde.pim.akonadiserver: Shutting down AkonadiServer...
org.kde.pim.akonadicontrol: Application '/nix/store/y2g9cfxqi6k686gkrhkir40v3zl3x04v-akonadi-22.04.1/bin/akonadiserver' exited normally...
```

### Additional context
Akonadi worked with Kalendar and CalDAV sync before reboot.

### Notify maintainers
@ttuegel @vandenoever @nyanloutre

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.53, NixOS, 22.05 (Quokka), 22.05.1711.c06d5fa9c60`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(fps): `""`
 - channels(root): `"nixos-22.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/181832
