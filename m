From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.apsw: 3.38.5-r1 -> 3.39.2.1
Date: Fri, 09 Sep 2022 18:09:06 +0000
Message-ID: <190516.c1242310400@nixpkgs.nixlore.dev>
In-Reply-To: <190516@nixpkgs.nixlore.dev>
References: <190516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190516#issuecomment-1242310400
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 190516` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build and already failed to build on hydra master:

- python310Packages.ormar: plain log <https://termbin.com/g8fd>
- python39Packages.ormar: plain log <https://termbin.com/98mt>
- semgrep: plain log <https://termbin.com/o3xvg>

  1 package failed to build and are new build failure:

- gwe: log was empty

48 packages built:

- calibre
- cozy
- dyndnsc
- etebase-server (python310Packages.etebase-server)
- etesync-dav
- gkraken
- matrix-commander
- mirage-im
- opsdroid
- pantalaimon
- pantalaimon-headless
- pgadmin4
- python310Packages.apsw
- python310Packages.dependency-injector
- python310Packages.etesync
- python310Packages.fastapi
- python310Packages.fastapi-mail
- python310Packages.flask-admin
- python310Packages.flask-security-too
- python310Packages.json-logging
- python310Packages.matrix-nio
- python310Packages.nplusone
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
- python39Packages.flask-admin
- python39Packages.flask-security-too
- python39Packages.json-logging
- python39Packages.matrix-nio
- python39Packages.nplusone
- python39Packages.peewee
- python39Packages.slowapi
- python39Packages.strawberry-graphql
- python39Packages.wtf-peewee
- s3ql
- soco-cli
- sqlite-web
- sublime-music
- theharvester
- vorta
- weechatScripts.weechat-matrix

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

opsdroid:

got build log for '/nix/store/vr6q95jlm9mfcxvn7l3999sqavhbbw4a-python3.10-opsdroid-0.25.0' from 'daemon'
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

got build log for '/nix/store/sss3z6flw8rh7p6x9ic27rzja34g3yyy-python3.10-apsw-3.39.2.1' from 'daemon'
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

got build log for '/nix/store/zndrf8rq24dj4bq7bh0h6s0iy3lf81kb-python3.10-dependency-injector-4.35.3' from 'daemon'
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

got build log for '/nix/store/sg7padqdagwsgzqsqb4rcx2rcvfpnck5-python3.10-etesync-0.12.1' from 'daemon'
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

got build log for '/nix/store/wlk1067ab8pargs4g2j3dxzlw2szanws-python3.10-fastapi-mail-1.1.4' from 'daemon'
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

got build log for '/nix/store/ids56ci1qjg128qswcma5rsjsdkzzwfp-python3.10-peewee-3.15.1' from 'daemon'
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

got build log for '/nix/store/ssf6ia18i2kcvbrc9kxch15ak5amf9bm-python3.10-slowapi-0.1.6' from 'daemon'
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

got build log for '/nix/store/4ra1w52yhc1q9jhpys3axyr30w66j432-python3.9-apsw-3.39.2.1' from 'daemon'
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

got build log for '/nix/store/6zgrjcbdbm0mbdwjx18wg693nmj5bxyl-python3.9-dependency-injector-4.35.3' from 'daemon'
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

got build log for '/nix/store/dlpj30gy70ijafpirqdjq6vjyhy9pp66-python3.9-etebase-server-0.9.1' from 'daemon'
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

got build log for '/nix/store/0qvr1147k6lmlkbpwysvs2p8yhi0cg92-python3.9-etesync-0.12.1' from 'daemon'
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

got build log for '/nix/store/07zhnrgzy3mzr4lj8kaq1jsn69jf923a-python3.9-fastapi-mail-1.1.4' from 'daemon'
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

got build log for '/nix/store/sv33rh8wd9kvabqahg80rly27fv15s0d-python3.9-peewee-3.15.1' from 'daemon'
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

got build log for '/nix/store/vrsbgk8y6n13jb71i24jwx0mikid6ijf-python3.9-slowapi-0.1.6' from 'daemon'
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

got build log for '/nix/store/fhwfiffkd6i7i6qvsqsdcxsrlrl7nncr-vorta-0.8.7' from 'daemon'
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

got build log for '/nix/store/6iafnip8bi041wv6v0y5jml82bn0iifr-python3.10-weechat-matrix-0.3.0' from 'daemon'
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
