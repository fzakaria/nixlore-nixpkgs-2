From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb: replace galera_new_cluster in postPatch instead of postInstall
Date: Tue, 06 Jul 2021 00:29:07 +0000
Message-ID: <129383.c874380810@nixpkgs.nixlore.dev>
In-Reply-To: <129383@nixpkgs.nixlore.dev>
References: <129383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129383#issuecomment-874380810
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129383` at cd7ca455 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- unixODBCDrivers.mysql <https://gist.github.com/58c34d477dcbeffabb7330b1678f458a>

  113 packages skipped due to time constraints:

- calligra
- diesel-cli
- digikam
- kmymoney
- libsForQt5.akonadi (libsForQt515.akonadi ,plasma5Packages.akonadi)
- libsForQt5.akonadi-calendar (libsForQt515.akonadi-calendar ,plasma5Packages.akonadi-calendar)
- libsForQt5.akonadi-calendar-tools (libsForQt515.akonadi-calendar-tools ,plasma5Packages.akonadi-calendar-tools)
- libsForQt5.akonadi-contacts (libsForQt515.akonadi-contacts ,plasma5Packages.akonadi-contacts)
- libsForQt5.akonadi-import-wizard (libsForQt515.akonadi-import-wizard ,plasma5Packages.akonadi-import-wizard)
- libsForQt5.akonadi-mime (libsForQt515.akonadi-mime ,plasma5Packages.akonadi-mime)
- ...

  2 packages built successfully:

- automysqlbackup
- mariadb

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 129383` at cd7ca455 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- unixODBCDrivers.mysql <https://gist.github.com/665983e048922496714bd4c23f32ac8c>

  114 packages skipped due to time constraints:

- calligra
- diesel-cli
- digikam
- kmymoney
- libsForQt5.akonadi (libsForQt515.akonadi ,plasma5Packages.akonadi)
- libsForQt5.akonadi-calendar (libsForQt515.akonadi-calendar ,plasma5Packages.akonadi-calendar)
- libsForQt5.akonadi-calendar-tools (libsForQt515.akonadi-calendar-tools ,plasma5Packages.akonadi-calendar-tools)
- libsForQt5.akonadi-contacts (libsForQt515.akonadi-contacts ,plasma5Packages.akonadi-contacts)
- libsForQt5.akonadi-import-wizard (libsForQt515.akonadi-import-wizard ,plasma5Packages.akonadi-import-wizard)
- libsForQt5.akonadi-mime (libsForQt515.akonadi-mime ,plasma5Packages.akonadi-mime)
- ...

  2 packages built successfully:

- automysqlbackup
- mariadb

  3 suggestions:

- warning: unused-argument

Unused argument: `fetchFromGitHub`.
Near pkgs/servers/sql/mariadb/default.nix:1:26:
```
  |
1 | { lib, stdenv, fetchurl, fetchFromGitHub, cmake, pkg-config, makeWrapper, ncurses, nixosTests
  |                          ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/servers/sql/mariadb/default.nix:127:5:
```
    |
127 |     ./cmake-plugin-includedir.patch
    |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/servers/sql/mariadb/default.nix:115:5:
```
    |
115 |     license     = licenses.gpl2;
    |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
