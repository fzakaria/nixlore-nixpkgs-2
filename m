From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mysql: properly configure mariadb for galera recovery
Date: Wed, 24 Feb 2021 13:27:43 +0000
Message-ID: <113487.c785074435@nixpkgs.nixlore.dev>
In-Reply-To: <113487@nixpkgs.nixlore.dev>
References: <113487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113487#issuecomment-785074435
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse don't need replace in file `bin/galera_recovery`? from:
```
eval ./bin/mysqld $cmdline_args --user=$user --wsrep_recover \
```
to full path
```
eval /nix/store/m5yy8nqbsjwj5khbwlnsfz7r3zlk9h8p-mariadb-server-10.5.8/bin/mysqld $cmdline_args --user=$user --wsrep_recover \
```
