From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.apsw: 3.39.2.1 -> 3.39.3.0
Date: Thu, 22 Sep 2022 15:07:16 +0000
Message-ID: <192402.c1255164081@nixpkgs.nixlore.dev>
In-Reply-To: <192402@nixpkgs.nixlore.dev>
References: <192402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192402#issuecomment-1255164081
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 192402` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build and already failed to build on hydra master:

- etesync-dav: log was empty
- pgadmin4: log was empty
- python310Packages.flask-admin: plain log <https://termbin.com/uqhl>
- python39Packages.flask-admin: plain log <https://termbin.com/bk2dm>

48 packages built:

- calibre
- cozy
- dyndnsc
- etebase-server (python310Packages.etebase-server)
- gkraken
- gwe
- matrix-commander
- mirage-im
- opsdroid
- pantalaimon
- pantalaimon-headless
- python310Packages.apsw
- python310Packages.dependency-injector
- python310Packages.etesync
- python310Packages.fastapi
- python310Packages.fastapi-mail
- python310Packages.flask-security-too
- python310Packages.json-logging
- python310Packages.matrix-nio
- python310Packages.nplusone
- python310Packages.ormar
- python310Packages.peewee
- python310Packages.slowapi
- python310Packages.strawberry-graphql
- python310Packages.wtf-peewee
- python39Packages.apsw
- python39Packages.dependency-injector
- python39Packages.etebase-server
- python39Packages.etesync
- python39Packages.fastapi
- python39Packages.fastapi-mail
- python39Packages.flask-security-too
- python39Packages.json-logging
- python39Packages.matrix-nio
- python39Packages.nplusone
- python39Packages.ormar
- python39Packages.peewee
- python39Packages.slowapi
- python39Packages.strawberry-graphql
- python39Packages.wtf-peewee
- s3ql
- semgrep
- soco-cli
- sqlite-web
- sublime-music
- theharvester
- vorta
- weechatScripts.weechat-matrix

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

gwe:

got build log for '/nix/store/ndf13hnz5d3db74y4jk1q39hrzjysikj-gwe-0.15.5' from 'daemon'
When evaluating attribute ‘gwe’:
warning: meson-cmake
Meson uses CMake as a fallback dependency resolution method and it likely is not necessary here. The message about cmake not being found is purely informational.

Near pkgs/tools/misc/gwe/default.nix:53:3:
```
   |
53 |   nativeBuildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/meson-cmake.md
warning: unused-argument
Unused argument: `makeWrapper`.
Near pkgs/tools/misc/gwe/default.nix:5:3:
```
  |
5 | , makeWrapper
  |   ^
```
opsdroid:

got build log for '/nix/store/sby8f6mryixf79c758kywvz5pj8rq4dg-python3.10-opsdroid-0.25.0' from 'daemon'
When evaluating attribute ‘opsdroid’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/applications/networking/opsdroid/default.nix:30:
```
   |
30 |     description = "An open source chat-ops bot framework";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python310Packages.apsw:

got build log for '/nix/store/i73lnx0b3vywx7fv4q4nm4clrrxw27jd-python3.10-apsw-3.39.3.0' from 'daemon'
When evaluating attribute ‘python310Packages.apsw’:
warning: unused-argument
Unused argument: `stdenv`.
Near pkgs/development/python-modules/apsw/default.nix:2:3:
```
  |
2 | , stdenv
  |   ^
```
python310Packages.dependency-injector:

got build log for '/nix/store/kvfcpjhj38glcv38adilrk38y22iq3i6-python3.10-dependency-injector-4.35.3' from 'daemon'
When evaluating attribute ‘python310Packages.dependency-injector’:
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'six>=1.7.0,<=1.15.0' doesn't match anything in file 'requirements.txt'
Near pkgs/development/python-modules/dependency-injector/default.nix:58:
```
   |
58 |     description = "Dependency injection microframework for Python";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

python310Packages.etesync:

got build log for '/nix/store/p0vqswbsnyvw82xb936kgkbya0w3hi5s-python3.10-etesync-0.12.1' from 'daemon'
When evaluating attribute ‘python310Packages.etesync’:
warning: unclear-gpl
`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/etesync/default.nix:52:5:
```
   |
52 |     license = licenses.lgpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

python310Packages.fastapi-mail:

got build log for '/nix/store/z9ffl6266gphq5l6l7h1ih3hpk6gjn2f-python3.10-fastapi-mail-1.1.4' from 'daemon'
When evaluating attribute ‘python310Packages.fastapi-mail’:
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'fastapi = "^0.75.0"' doesn't match anything in file 'pyproject.toml'
Near pkgs/development/python-modules/fastapi-mail/default.nix:73:
```
   |
73 |     description = "Module for sending emails and attachments";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'httpx = "^0.22.0"' doesn't match anything in file 'pyproject.toml'
Near pkgs/development/python-modules/fastapi-mail/default.nix:73:
```
   |
73 |     description = "Module for sending emails and attachments";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

python310Packages.ormar:

got build log for '/nix/store/jym2qar1l0rlzxsbcl88kg3232211kj0-python3.10-ormar-0.11.3' from 'daemon'
When evaluating attribute ‘python310Packages.ormar’:
warning: duplicate-check-inputs
Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.10-aiomysql-0.1.1
- python3.10-aiosqlite-0.17.0
- python3.10-asyncpg-0.26.0
- python3.10-psycopg2-2.9.3

Near pkgs/development/python-modules/ormar/default.nix:58:3:
```
   |
58 |   checkInputs = [
   |   ^
```
Near pkgs/development/python-modules/ormar/default.nix:43:3:
```
   |
43 |   propagatedBuildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md

python310Packages.peewee:

got build log for '/nix/store/0hcs0p4n22sb4040gc209wqnmanrb7q8-python3.10-peewee-3.15.1' from 'daemon'
When evaluating attribute ‘python310Packages.peewee’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/peewee/default.nix:62:5:
```
   |
62 |     maintainers = with maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python310Packages.slowapi:

got build log for '/nix/store/qad6lr6m4zbxcvswdvd2b1ba6c591qyc-python3.10-slowapi-0.1.6' from 'daemon'
When evaluating attribute ‘python310Packages.slowapi’:
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'redis = "^3.4.1"' doesn't match anything in file 'pyproject.toml'
Near pkgs/development/python-modules/slowapi/default.nix:66:
```
   |
66 |     description = "Python library for API rate limiting";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

python39Packages.apsw:

got build log for '/nix/store/6rh7yfq67d44m2aq69hnr9x82xky9vpg-python3.9-apsw-3.39.3.0' from 'daemon'
When evaluating attribute ‘python39Packages.apsw’:
warning: unused-argument
Unused argument: `stdenv`.
Near pkgs/development/python-modules/apsw/default.nix:2:3:
```
  |
2 | , stdenv
  |   ^
```
python39Packages.dependency-injector:

got build log for '/nix/store/q2b7y2i59ri2sf0k0hwlx5sgp22di0z4-python3.9-dependency-injector-4.35.3' from 'daemon'
When evaluating attribute ‘python39Packages.dependency-injector’:
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'six>=1.7.0,<=1.15.0' doesn't match anything in file 'requirements.txt'
Near pkgs/development/python-modules/dependency-injector/default.nix:58:
```
   |
58 |     description = "Dependency injection microframework for Python";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

python39Packages.etebase-server:

got build log for '/nix/store/vsqskj0hmnxqvr8i4ypkr1118scirs5i-python3.9-etebase-server-0.9.1' from 'daemon'
When evaluating attribute ‘python39Packages.etebase-server’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/servers/etebase/default.nix:39:
```
   |
39 |     description = "An Etebase (EteSync 2.0) server so you can run your own.";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.etesync:

got build log for '/nix/store/yzfhr7zl27nvva647ficnxxl7aawjkkz-python3.9-etesync-0.12.1' from 'daemon'
When evaluating attribute ‘python39Packages.etesync’:
warning: unclear-gpl
`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/etesync/default.nix:52:5:
```
   |
52 |     license = licenses.lgpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

python39Packages.fastapi-mail:

got build log for '/nix/store/vz4bxhjwja33zmbi9vms6xg6jb0v1mnz-python3.9-fastapi-mail-1.1.4' from 'daemon'
When evaluating attribute ‘python39Packages.fastapi-mail’:
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'fastapi = "^0.75.0"' doesn't match anything in file 'pyproject.toml'
Near pkgs/development/python-modules/fastapi-mail/default.nix:73:
```
   |
73 |     description = "Module for sending emails and attachments";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'httpx = "^0.22.0"' doesn't match anything in file 'pyproject.toml'
Near pkgs/development/python-modules/fastapi-mail/default.nix:73:
```
   |
73 |     description = "Module for sending emails and attachments";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

python39Packages.ormar:

got build log for '/nix/store/2nw2rddmmdy6n7q8fjc6yl1g3pbq2kiz-python3.9-ormar-0.11.3' from 'daemon'
When evaluating attribute ‘python39Packages.ormar’:
warning: duplicate-check-inputs
Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.9-aiomysql-0.1.1
- python3.9-aiosqlite-0.17.0
- python3.9-asyncpg-0.26.0
- python3.9-psycopg2-2.9.3

Near pkgs/development/python-modules/ormar/default.nix:58:3:
```
   |
58 |   checkInputs = [
   |   ^
```
Near pkgs/development/python-modules/ormar/default.nix:43:3:
```
   |
43 |   propagatedBuildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md

python39Packages.peewee:

got build log for '/nix/store/9v55qkp0qwzc7iqz6l0m0pxln1jkqzh4-python3.9-peewee-3.15.1' from 'daemon'
When evaluating attribute ‘python39Packages.peewee’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/peewee/default.nix:62:5:
```
   |
62 |     maintainers = with maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python39Packages.slowapi:

got build log for '/nix/store/05zkqlswqzda31ax22gc6lmphc7hc7qj-python3.9-slowapi-0.1.6' from 'daemon'
When evaluating attribute ‘python39Packages.slowapi’:
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'redis = "^3.4.1"' doesn't match anything in file 'pyproject.toml'
Near pkgs/development/python-modules/slowapi/default.nix:66:
```
   |
66 |     description = "Python library for API rate limiting";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

semgrep:

got build log for '/nix/store/a71nqglh9pmzyai0vcgs7ai26c0i6g4w-semgrep-0.112.1' from 'daemon'
When evaluating attribute ‘semgrep’:
warning: unused-argument
Unused argument: `lib`.
Near pkgs/tools/security/semgrep/default.nix:1:3:
```
  |
1 | { lib
  |   ^
```
warning: unused-argument
Unused argument: `fetchFromGitHub`.
Near pkgs/tools/security/semgrep/default.nix:2:3:
```
  |
2 | , fetchFromGitHub
  |   ^
```
vorta:

got build log for '/nix/store/263y6hwcgdbmg7vdyj407grcfmi1jkk1-vorta-0.8.7' from 'daemon'
When evaluating attribute ‘vorta’:
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'setuptools_git' doesn't match anything in file 'setup.cfg'
Near pkgs/applications/backup/vorta/default.nix:90:
```
   |
90 |     description = "Desktop Backup Client for Borg";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'pytest-runner' doesn't match anything in file 'setup.cfg'
Near pkgs/applications/backup/vorta/default.nix:90:
```
   |
90 |     description = "Desktop Backup Client for Borg";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

weechatScripts.weechat-matrix:

got build log for '/nix/store/ymic71kxdx4754abd12m79lfzgwq05kw-python3.10-weechat-matrix-0.3.0' from 'daemon'
When evaluating attribute ‘weechatScripts.weechat-matrix’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/applications/networking/irc/weechat/scripts/weechat-matrix/default.nix:86:
```
   |
86 |     description = "A Python plugin for Weechat that lets Weechat communicate over the Matrix protocol";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
