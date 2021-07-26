From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql_jdbc: modernize
Date: Mon, 26 Jul 2021 22:53:55 +0000
Message-ID: <131529.c887080104@nixpkgs.nixlore.dev>
In-Reply-To: <131529@nixpkgs.nixlore.dev>
References: <131529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131529#issuecomment-887080104
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131529` at 3c188357 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- jboss_mysql_jdbc
- keycloak
- liquibase
- mysql_jdbc
- squirrel-sql
- tomcat_mysql_jdbc

--------

Result of `nixpkgs-review pr 131529` at 3c188357 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages built successfully:

- atlassian-confluence
- jboss_mysql_jdbc
- keycloak
- liquibase
- mysql_jdbc
- squirrel-sql
- tomcat_mysql_jdbc

  3 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/servers/sql/mysql/jdbc/default.nix:30:5:
```
   |
30 |     license = licenses.gpl2;
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/sql/mysql/jdbc/default.nix:28:5:
```
   |
28 |     maintainers = with maintainers; [ ];
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/sql/mysql/jdbc/default.nix:16:3:
```
   |
16 |   installPhase = ''
   |   ^
```
