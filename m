From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] php8*: disable PCRE2 JIT SEAlloc to avoid crashes when forking
Date: Tue, 29 Nov 2022 17:54:16 +0000
Message-ID: <203634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203634
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This is a follow up to #200815 and #184634.

The PCRE2 JIT SEAlloc does not support the `fork()` as announced in [their README](https://www.pcre.org/readme.txt
):
> If you are enabling JIT under SELinux environment you may also want to add
>  --enable-jit-sealloc, which enables the use of an executable memory allocator
>  that is compatible with SELinux. Warning: this allocator is experimental!
>  It does not support fork() operation and may crash when no disk space is
>  available. This option has no effect if JIT is disabled.

As a result using it in PHP can break apps and tools, it can only be enabled under very specific context where you have a full picture of what the PHP code is doing.

This contribution disables again the PCRE2 JIT SEAlloc and extends the existing PHP/PCRE2 tests to make sure we do not enable it again by mistake.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages marked as broken and skipped:

- kcachegrind
- libsForQt512.kcachegrind
- libsForQt514.kcachegrind
- php80Extensions.datadog_trace
- php80Extensions.gnupg
- php80Packages.php-parallel-lint
- pulseeffects-pw

  3 packages failed to build:

- php82Extensions.datadog_trace
- php82Extensions.gnupg
- php82Extensions.pdo_oci

  333 packages built:

- adminer
- php (apacheHttpdPackages.php)
- arcanist
- bookstack
- drush
- easyeffects
- engelsystem
- freshrss
- icingaweb2
- libsForQt5.kcachegrind
- lsp-plugins
- matomo
- matomo-beta
- nagios
- nextcloud-news-updater
- nominatim
- pdepend
- phoronix-test-suite
- php80
- php80Extensions.amqp
- php80Extensions.apcu
- php80Extensions.ast
- php80Extensions.bcmath
- php80Extensions.bz2
- php80Extensions.calendar
- php80Extensions.couchbase
- php80Extensions.ctype
- php80Extensions.curl
- php80Extensions.dba
- php80Extensions.dom
- php80Extensions.ds
- php80Extensions.enchant
- php80Extensions.event
- php80Extensions.exif
- php80Extensions.ffi
- php80Extensions.fileinfo
- php80Extensions.filter
- php80Extensions.ftp
- php80Extensions.gd
- php80Extensions.gettext
- php80Extensions.gmp
- php80Extensions.grpc
- php80Extensions.iconv
- php80Extensions.igbinary
- php80Extensions.imagick
- php80Extensions.imap
- php80Extensions.inotify
- php80Extensions.intl
- php80Extensions.ldap
- php80Extensions.mailparse
- php80Extensions.maxminddb
- php80Extensions.mbstring
- php80Extensions.memcached
- php80Extensions.mongodb
- php80Extensions.mysqli
- php80Extensions.mysqlnd
- php80Extensions.oci8
- php80Extensions.opcache
- php80Extensions.openssl
- php80Extensions.openssl-legacy
- php80Extensions.openswoole
- php80Extensions.pcntl
- php80Extensions.pcov
- php80Extensions.pdlib
- php80Extensions.pdo
- php80Extensions.pdo_dblib
- php80Extensions.pdo_mysql
- php80Extensions.pdo_oci
- php80Extensions.pdo_odbc
- php80Extensions.pdo_pgsql
- php80Extensions.pdo_sqlite
- php80Extensions.pdo_sqlsrv
- php80Extensions.pgsql
- php80Extensions.pinba
- php80Extensions.posix
- php80Extensions.protobuf
- php80Extensions.pspell
- php80Extensions.rdkafka
- php80Extensions.readline
- php80Extensions.redis
- php80Extensions.session
- php80Extensions.shmop
- php80Extensions.simplexml
- php80Extensions.smbclient
- php80Extensions.snmp
- php80Extensions.snuffleupagus
- php80Extensions.soap
- php80Extensions.sockets
- php80Extensions.sodium
- php80Extensions.sqlite3
- php80Extensions.sqlsrv
- php80Extensions.swoole
- php80Extensions.sysvmsg
- php80Extensions.sysvsem
- php80Extensions.sysvshm
- php80Extensions.tidy
- php80Extensions.tokenizer
- php80Extensions.xdebug
- php80Extensions.xml
- php80Extensions.xmlreader
- php80Extensions.xmlwriter
- php80Extensions.xsl
- php80Extensions.yaml
- php80Extensions.zend_test
- php80Extensions.zip
- php80Extensions.zlib
- php80Packages.box
- php80Packages.composer
- php80Packages.deployer
- php80Packages.grumphp
- php80Packages.phing
- php80Packages.phive
- php80Packages.php-cs-fixer
- php80Packages.phpcbf
- php80Packages.phpcs
- php80Packages.phpmd
- php80Packages.phpstan
- php80Packages.psalm
- php80Packages.psysh
- php81Extensions.amqp
- php81Extensions.apcu
- php81Extensions.ast
- php81Extensions.bcmath
- php81Extensions.bz2
- php81Extensions.calendar
- php81Extensions.couchbase
- php81Extensions.ctype
- php81Extensions.curl
- php81Extensions.datadog_trace
- php81Extensions.dba
- php81Extensions.dom
- php81Extensions.ds
- php81Extensions.enchant
- php81Extensions.event
- php81Extensions.exif
- php81Extensions.ffi
- php81Extensions.fileinfo
- php81Extensions.filter
- php81Extensions.ftp
- php81Extensions.gd
- php81Extensions.gettext
- php81Extensions.gmp
- php81Extensions.gnupg
- php81Extensions.grpc
- php81Extensions.iconv
- php81Extensions.igbinary
- php81Extensions.imagick
- php81Extensions.imap
- php81Extensions.inotify
- php81Extensions.intl
- php81Extensions.ldap
- php81Extensions.mailparse
- php81Extensions.maxminddb
- php81Extensions.mbstring
- php81Extensions.memcached
- php81Extensions.mongodb
- php81Extensions.mysqli
- php81Extensions.mysqlnd
- php81Extensions.oci8
- php81Extensions.opcache
- php81Extensions.openssl
- php81Extensions.openssl-legacy
- php81Extensions.openswoole
- php81Extensions.pcntl
- php81Extensions.pcov
- php81Extensions.pdlib
- php81Extensions.pdo
- php81Extensions.pdo_dblib
- php81Extensions.pdo_mysql
- php81Extensions.pdo_oci
- php81Extensions.pdo_odbc
- php81Extensions.pdo_pgsql
- php81Extensions.pdo_sqlite
- php81Extensions.pdo_sqlsrv
- php81Extensions.pgsql
- php81Extensions.pinba
- php81Extensions.posix
- php81Extensions.protobuf
- php81Extensions.pspell
- php81Extensions.rdkafka
- php81Extensions.readline
- php81Extensions.redis
- php81Extensions.session
- php81Extensions.shmop
- php81Extensions.simplexml
- php81Extensions.smbclient
- php81Extensions.snmp
- php81Extensions.snuffleupagus
- php81Extensions.soap
- php81Extensions.sockets
- php81Extensions.sodium
- php81Extensions.sqlite3
- php81Extensions.sqlsrv
- php81Extensions.swoole
- php81Extensions.sysvmsg
- php81Extensions.sysvsem
- php81Extensions.sysvshm
- php81Extensions.tidy
- php81Extensions.tokenizer
- php81Extensions.xdebug
- php81Extensions.xml
- php81Extensions.xmlreader
- php81Extensions.xmlwriter
- php81Extensions.xsl
- php81Extensions.yaml
- php81Extensions.zend_test
- php81Extensions.zip
- php81Extensions.zlib
- php81Packages.box
- php81Packages.composer
- php81Packages.deployer
- php81Packages.grumphp
- php81Packages.phing
- php81Packages.phive
- php81Packages.php-cs-fixer
- php81Packages.php-parallel-lint
- php81Packages.phpcbf
- php81Packages.phpcs
- php81Packages.phpmd
- php81Packages.phpstan
- php81Packages.psalm
- php81Packages.psysh
- php82
- php82Extensions.amqp
- php82Extensions.apcu
- php82Extensions.ast
- php82Extensions.bcmath
- php82Extensions.bz2
- php82Extensions.calendar
- php82Extensions.couchbase
- php82Extensions.ctype
- php82Extensions.curl
- php82Extensions.dba
- php82Extensions.dom
- php82Extensions.ds
- php82Extensions.enchant
- php82Extensions.event
- php82Extensions.exif
- php82Extensions.ffi
- php82Extensions.fileinfo
- php82Extensions.filter
- php82Extensions.ftp
- php82Extensions.gd
- php82Extensions.gettext
- php82Extensions.gmp
- php82Extensions.grpc
- php82Extensions.iconv
- php82Extensions.igbinary
- php82Extensions.imagick
- php82Extensions.imap
- php82Extensions.inotify
- php82Extensions.intl
- php82Extensions.ldap
- php82Extensions.mailparse
- php82Extensions.maxminddb
- php82Extensions.mbstring
- php82Extensions.memcached
- php82Extensions.mongodb
- php82Extensions.mysqli
- php82Extensions.mysqlnd
- php82Extensions.oci8
- php82Extensions.opcache
- php82Extensions.openssl
- php82Extensions.openssl-legacy
- php82Extensions.openswoole
- php82Extensions.pcntl
- php82Extensions.pcov
- php82Extensions.pdlib
- php82Extensions.pdo
- php82Extensions.pdo_dblib
- php82Extensions.pdo_mysql
- php82Extensions.pdo_odbc
- php82Extensions.pdo_pgsql
- php82Extensions.pdo_sqlite
- php82Extensions.pdo_sqlsrv
- php82Extensions.pgsql
- php82Extensions.pinba
- php82Extensions.posix
- php82Extensions.protobuf
- php82Extensions.pspell
- php82Extensions.rdkafka
- php82Extensions.readline
- php82Extensions.redis
- php82Extensions.session
- php82Extensions.shmop
- php82Extensions.simplexml
- php82Extensions.smbclient
- php82Extensions.snmp
- php82Extensions.snuffleupagus
- php82Extensions.soap
- php82Extensions.sockets
- php82Extensions.sodium
- php82Extensions.sqlite3
- php82Extensions.sqlsrv
- php82Extensions.swoole
- php82Extensions.sysvmsg
- php82Extensions.sysvsem
- php82Extensions.sysvshm
- php82Extensions.tidy
- php82Extensions.tokenizer
- php82Extensions.xdebug
- php82Extensions.xml
- php82Extensions.xmlreader
- php82Extensions.xmlwriter
- php82Extensions.xsl
- php82Extensions.yaml
- php82Extensions.zend_test
- php82Extensions.zip
- php82Extensions.zlib
- php82Packages.box
- php82Packages.composer
- php82Packages.deployer
- php82Packages.grumphp
- php82Packages.phing
- php82Packages.phive
- php82Packages.php-cs-fixer
- php82Packages.php-parallel-lint
- php82Packages.phpcbf
- php82Packages.phpcs
- php82Packages.phpmd
- php82Packages.phpstan
- php82Packages.psalm
- php82Packages.psysh
- platformsh
- pulseeffects-legacy
- qcachegrind
- rss-bridge-cli
- snipe-it
- unit
- weechat
- weechat-unwrapped
- wp-cli
- yle-dl

---
GitHub: https://github.com/NixOS/nixpkgs/pull/203634
base-commit: d54eca4cbb1ffab0219ece8b3351894ef1ea7594
