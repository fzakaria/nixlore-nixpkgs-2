From: "joseph-long" <joseph-long@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: After upgrading from 20.03 to 20.09, mysql no longer starts
Date: Mon, 22 Feb 2021 17:59:14 +0000
Message-ID: <100177.c783558934@nixpkgs.nixlore.dev>
In-Reply-To: <100177@nixpkgs.nixlore.dev>
References: <100177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100177#issuecomment-783558934
X-GitHub-Login: joseph-long
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This bit me recently. A breaking change that can make your database service not start seems like it should be rolled out incrementally: opt-in to hardening with a required attribute `useHardenedServiceConfig = true;` in 20.09 and then have a removed option error in 21.03 to indicate that this is the new default. (Still wouldn't help you if you jumped from 20.03 to 21.03, I guess.)

On the whole, I'm not too mad, since this is the first time a major NixOS upgrade has had *any* such surprises. On the other hand, unsurprising-ness is my favorite feature of NixOS :)

The thing missing for me from the docs is what to fix after foolishly upgrading without reviewing all the release notes. For me, it was: comment out any `ensureUsers` and `ensureDatabases`, then switch to the new config, run `sudo /nix/store/...store path../bin/mysql -u root` and paste the commands from above:

```
$ sudo /nix/store/xvmrwjlfbidh4izn1lnvhdv72lxc8lzl-mariadb-server-10.4.17/bin/mysql -u root -N
Welcome to the MariaDB monitor.  Commands end with ; or \g.
Your MariaDB connection id is 16
Server version: 10.4.17-MariaDB MariaDB Server

Copyright (c) 2000, 2018, Oracle, MariaDB Corporation Ab and others.

Type 'help;' or '\h' for help. Type '\c' to clear the current input statement.

MariaDB [(none)]> CREATE USER IF NOT EXISTS 'mysql'@'localhost' identified with unix_socket;
Query OK, 0 rows affected (0.002 sec)

MariaDB [(none)]> GRANT ALL PRIVILEGES ON *.* TO 'mysql'@'localhost' WITH GRANT OPTION;
Query OK, 0 rows affected (0.001 sec)
```

Then it's safe to uncomment the `ensureUsers` and `ensureDatabases` attributes and rebuild and mysql should start.
