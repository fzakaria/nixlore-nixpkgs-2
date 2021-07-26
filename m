From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] servers: replace name with pname&version
Date: Mon, 26 Jul 2021 16:06:29 +0000
Message-ID: <131523.c886832924@nixpkgs.nixlore.dev>
In-Reply-To: <131523@nixpkgs.nixlore.dev>
References: <131523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131523#issuecomment-886832924
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131523` at 9200ed17 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- sipwitch
- virtuoso
- virtuoso6
- virtuoso7

  1 package failed to build:

- domoticz <https://gist.github.com/4fa886c11a5711cba96eb5fba7ff1b8f>

  2 packages skipped due to time constraints:

- gobby
- links2

  82 packages built successfully:

- adguardhome
- aerc
- apcupsd
- atlassian-confluence
- automysqlbackup
- bftpd
- bookstack
- charybdis
- colordiff
- dasht
- diffoscope
- diffoscopeMinimal
- elasticsearch (elasticsearch6)
- elasticsearch-oss (elasticsearch6-oss)
- elasticsearch7
- elasticsearch7-oss
- elasticsearchPlugins.analysis-icu
- elasticsearchPlugins.analysis-lemmagen
- elasticsearchPlugins.analysis-phonetic
- elasticsearchPlugins.discovery-ec2
- elasticsearchPlugins.ingest-attachment
- elasticsearchPlugins.repository-gcs
- elasticsearchPlugins.repository-s3
- elasticsearchPlugins.search-guard
- elinks
- fbterm
- fff
- fingerd_bsd
- fte
- gbsplay
- gotify-server
- gpm
- gpm-ncurses
- grafana-image-renderer
- gsmartcontrol
- gss
- hashi-ui
- hasura-cli
- heapster
- holochain-go
- icecast
- ircdHybrid
- jboss_mysql_jdbc
- jed
- jupp
- keycloak
- leafnode
- libinfinity
- libviper
- liquibase
- logrotate
- mailutils
- mc
- micro-httpd
- mysql_jdbc
- nas
- neard
- neomutt
- nextcloud-news-updater
- partition-manager
- picolisp
- postgresqlPackages.pg_similarity (postgresql11Packages.pg_similarity)
- prometheus-jmx-httpserver
- prometheus-tor-exporter
- pure-ftpd
- ranger
- redstore
- shishi
- silc_server
- slurm-spank-x11
- smartmontools
- squirrel-sql
- tlp
- tmpmail
- tomcat_mysql_jdbc
- vimPlugins.vim-dasht
- vsftpd
- vwm
- w3m (w3m-full)
- w3m-nographics
- w3m-nox
- xinetd

  46 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/sql/mysql/jdbc/default.nix:16:3:
```
   |
16 |   meta = {
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/fingerd/bsd-fingerd/default.nix:22:3:
```
   |
22 |   meta = with lib; {
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/servers/icecast/default.nix:31:5:
```
   |
31 |     license = lib.licenses.gpl2;
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/news/leafnode/default.nix:32:3:
```
   |
32 |   meta = {
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/nas/default.nix:30:5:
```
   |
30 |     maintainers = [ ];
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/servers/sql/postgresql/ext/pg_similarity.nix:15:3:
```
   |
15 |   buildPhase = "USE_PGXS=1 make";
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/servers/irc/charybdis/default.nix:34:5:
```
   |
34 |     license     = licenses.gpl2;
   |     ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

python2.pkgs.wrapPython is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/servers/neard/default.nix:13:3:
```
   |
13 |   buildInputs = [ systemd glib dbus libnl pythonPackages.python pythonPackages.wrapPython ];
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/servers/neard/default.nix:33:5:
```
   |
33 |     license     = licenses.gpl2;
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/servers/sql/postgresql/ext/pg_similarity.nix:29:5:
```
   |
29 |     license = lib.licenses.gpl2;
   |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/http/jboss/jdbc/mysql/default.nix:11:3:
```
   |
11 |   meta = {
   |   ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/sql/mysql/jdbc/default.nix:16:3:
```
   |
16 |   meta = {
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/ftp/pure-ftpd/default.nix:33:5:
```
   |
33 |     maintainers = [ ];
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/search/elasticsearch/7.x.nix:53:3:
```
   |
53 |   installPhase = ''
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/http/tomcat/jdbc/mysql/default.nix:11:3:
```
   |
11 |   meta = {
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/hashi-ui/default.nix:15:3:
```
   |
15 |   installPhase = ''
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

rsync is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix:294:7:
```
    |
294 |       buildInputs = [ yarn nodejs rsync ] ++ extraBuildInputs;
    |       ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/http/jboss/jdbc/mysql/default.nix:11:3:
```
   |
11 |   meta = {
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/servers/computing/slurm-spank-x11/default.nix:13:3:
```
   |
13 |   buildPhase = ''
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/servers/search/elasticsearch/6.x.nix:26:15:
```
   |
26 |   patches = [ ./es-home-6.x.patch ];
   |               ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

man is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/servers/apcupsd/default.nix:17:3:
```
   |
17 |   buildInputs = [ util-linux man ] ++ lib.optional enableCgiScripts gd;
   |   ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/http/tomcat/jdbc/mysql/default.nix:11:3:
```
   |
11 |   meta = {
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/servers/adguardhome/default.nix:21:5:
```
   |
21 |     license = licenses.gpl3;
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/servers/gpm/default.nix:59:5:
```
   |
59 |     license = licenses.gpl2;
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/monitoring/prometheus/jmx-httpserver.nix:19:3:
```
   |
19 |   installPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/adguardhome/default.nix:12:3:
```
   |
12 |   installPhase = ''
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

git is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/servers/domoticz/default.nix:44:3:
```
   |
44 |   buildInputs = [
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/irc/ircd-hybrid/default.nix:22:3:
```
   |
22 |   meta = {
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/servers/ftp/pure-ftpd/default.nix:13:5:
```
   |
13 |     (fetchpatch {
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/computing/slurm-spank-x11/default.nix:20:3:
```
   |
20 |   installPhase = ''
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/servers/ftp/vsftpd/default.nix:14:15:
```
   |
14 |   patches = [ ./CVE-2015-1419.patch ];
   |               ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/xinetd/default.nix:25:3:
```
   |
25 |   meta = {
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/servers/ftp/pure-ftpd/default.nix:18:5:
```
   |
18 |     (fetchpatch {
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/domoticz/default.nix:77:3:
```
   |
77 |   installPhase = ''
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

util-linux is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/servers/apcupsd/default.nix:17:3:
```
   |
17 |   buildInputs = [ util-linux man ] ++ lib.optional enableCgiScripts gd;
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/servers/search/elasticsearch/7.x.nix:37:15:
```
   |
37 |   patches = [ ./es-home-6.x.patch ];
   |               ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/sql/postgresql/ext/pg_similarity.nix:16:3:
```
   |
16 |   installPhase = ''
   |   ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/irc/ircd-hybrid/default.nix:22:3:
```
   |
22 |   meta = {
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/search/elasticsearch/6.x.nix:42:3:
```
   |
42 |   installPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/servers/apcupsd/default.nix:58:5:
```
   |
58 |     license = licenses.gpl2;
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/servers/ftp/vsftpd/default.nix:39:5:
```
   |
39 |     license = licenses.gpl2;
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/servers/fingerd/bsd-fingerd/default.nix:16:15:
```
   |
16 |   patches = [ ./ubuntu-0.17-9.patch ];
   |               ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/servers/xinetd/default.nix:13:5:
```
   |
13 |     (fetchpatch {
   |     ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '-dirafter' doesn't match anything in file 'Makefile'
Near pkgs/servers/ftp/vsftpd/default.nix:38:0:
```
   |
38 |     description = "A very secure FTP daemon";
   | ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/servers/silc-server/default.nix:15:5:
```
   |
15 |     license = lib.licenses.gpl2;
   |     ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

yarn is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix:294:7:
```
    |
294 |       buildInputs = [ yarn nodejs rsync ] ++ extraBuildInputs;
    |       ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 131523` at 9200ed17 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- sipwitch
- virtuoso
- virtuoso6

  1 package failed to build:

- domoticz <https://gist.github.com/6b4c56c70d880700d6e85fae2c16e9d3>

  5 packages skipped due to time constraints:

- gobby
- libinfinity
- links2
- mc
- neomutt

  70 packages built successfully:

- adguardhome
- aerc
- apcupsd
- automysqlbackup
- bftpd
- bookstack
- charybdis
- colordiff
- dasht
- diffoscopeMinimal
- elasticsearch (elasticsearch6)
- elasticsearch-oss (elasticsearch6-oss)
- elasticsearchPlugins.analysis-icu
- elasticsearchPlugins.analysis-lemmagen
- elasticsearchPlugins.analysis-phonetic
- elasticsearchPlugins.discovery-ec2
- elasticsearchPlugins.ingest-attachment
- elasticsearchPlugins.repository-gcs
- elasticsearchPlugins.repository-s3
- elasticsearchPlugins.search-guard
- elinks
- fbterm
- fff
- fingerd_bsd
- fte
- gotify-server
- gpm
- gpm-ncurses
- grafana-image-renderer
- gsmartcontrol
- gss
- hasura-cli
- heapster
- holochain-go
- icecast
- ircdHybrid
- jboss_mysql_jdbc
- jed
- jupp
- keycloak
- leafnode
- libviper
- liquibase
- logrotate
- mailutils
- micro-httpd
- mysql_jdbc
- nas
- neard
- nextcloud-news-updater
- picolisp
- postgresqlPackages.pg_similarity (postgresql11Packages.pg_similarity)
- prometheus-jmx-httpserver
- prometheus-tor-exporter
- pure-ftpd
- ranger
- redstore
- shishi
- silc_server
- slurm-spank-x11
- smartmontools
- squirrel-sql
- tlp
- tomcat_mysql_jdbc
- vsftpd
- vwm
- w3m (w3m-full)
- w3m-nographics
- w3m-nox
- xinetd

  10 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/computing/slurm-spank-x11/default.nix:20:3:
```
   |
20 |   installPhase = ''
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/fingerd/bsd-fingerd/default.nix:22:3:
```
   |
22 |   meta = with lib; {
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/http/jboss/jdbc/mysql/default.nix:11:3:
```
   |
11 |   meta = {
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/servers/silc-server/default.nix:15:5:
```
   |
15 |     license = lib.licenses.gpl2;
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/servers/adguardhome/default.nix:21:5:
```
   |
21 |     license = licenses.gpl3;
   |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/http/jboss/jdbc/mysql/default.nix:11:3:
```
   |
11 |   meta = {
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/adguardhome/default.nix:12:3:
```
   |
12 |   installPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/servers/computing/slurm-spank-x11/default.nix:13:3:
```
   |
13 |   buildPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/servers/gpm/default.nix:59:5:
```
   |
59 |     license = licenses.gpl2;
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/servers/fingerd/bsd-fingerd/default.nix:16:15:
```
   |
16 |   patches = [ ./ubuntu-0.17-9.patch ];
   |               ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
