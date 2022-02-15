From: "MarekPasnikowski" <MarekPasnikowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Akonadi Does Not Work
Date: Tue, 15 Feb 2022 23:51:52 +0000
Message-ID: <160145.c1040915754@nixpkgs.nixlore.dev>
In-Reply-To: <160145@nixpkgs.nixlore.dev>
References: <160145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160145#issuecomment-1040915754
X-GitHub-Login: MarekPasnikowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two observations:

1. I first started KMail and it spawned a new dbus process after I had killed the previous extra. Akonadi failed like always.
2. There is progress when I cleaned the processes and started just akonadi.

```
[marek@obikawa-acer:~]$ akonadictl start --verbose
org.kde.pim.akonadictl: Starting Akonadi Server...
QSocketNotifier: Can only be used with threads started with QThread
org.kde.pim.akonadictl:    done.
Connecting to deprecated signal QDBusConnectionInterface::serviceOwnerChanged(QString,QString,QString)

[marek@obikawa-acer:~]$ org.kde.pim.akonadiserver: Starting up the Akonadi Server...
org.kde.pim.akonadiserver: Found mysql_install_db:  "/nix/store/8sw0fqxh0968ndarm2dlpv4pzasxlv8f-mariadb-server-10.6.5/bin/mysql_install_db"
org.kde.pim.akonadiserver: Found mysqlcheck:  "/nix/store/8sw0fqxh0968ndarm2dlpv4pzasxlv8f-mariadb-server-10.6.5/bin/mysqlcheck"
org.kde.pim.akonadiserver: Using mysqld: "/nix/store/8sw0fqxh0968ndarm2dlpv4pzasxlv8f-mariadb-server-10.6.5/bin/mysqld"
org.kde.pim.akonadiserver: mysqld reports version 10.6.5 (MariaDB)
org.kde.pim.akonadiserver: Found a mysqld pid file, checking whether the server is still running...
org.kde.pim.akonadiserver: No mysqld process with specified PID is running. Removing the pidfile and starting a new instance...
org.kde.pim.akonadiserver: Executing: "/nix/store/8sw0fqxh0968ndarm2dlpv4pzasxlv8f-mariadb-server-10.6.5/bin/mysqld" "--defaults-file=/home/marek/.local/share/akonadi/mysql.conf --datadir=/home/marek/.local/share/akonadi/db_data/ --socket=/run/user/1000/akonadi/mysql.socket --pid-file=/run/user/1000/akonadi/mysql.pid"
org.kde.pim.akonadiserver: Executing:  "/nix/store/8sw0fqxh0968ndarm2dlpv4pzasxlv8f-mariadb-server-10.6.5/bin/mysqlcheck" "--defaults-file=/home/marek/.local/share/akonadi/mysql.conf --check-upgrade --auto-repair --socket=/run/user/1000/akonadi/mysql.socket akonadi"
org.kde.pim.akonadicontrol: Service "org.kde.systemmonitor" owner changed from ":1.164" to ""
org.kde.pim.akonadicontrol: Service "org.kde.systemmonitor" owner changed from "" to ":1.169"
org.kde.pim.akonadicontrol: Service "org.kde.systemmonitor" owner changed from ":1.169" to ""
```

EDIT:

Afterwards, I tried KMail again. And again, it led to creation of a new dbus process ( I just realized, that it was reported as zombie, and its parent was 1674; and finally, after looking again it disappeared. ) KMail is still dysfunctional regardless of anything.
