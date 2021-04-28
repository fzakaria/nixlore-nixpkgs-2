From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openldap: Enable argon2 hash support by default
Date: Wed, 28 Apr 2021 22:30:00 +0000
Message-ID: <121082.c828823376@nixpkgs.nixlore.dev>
In-Reply-To: <121082@nixpkgs.nixlore.dev>
References: <121082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121082#issuecomment-828823376
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121082` at 3466530d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  319 packages marked as broken and skipped:

- bareos
- gimpPlugins.exposureBlend
- gimpPlugins.texturize
- glimpsePlugins.exposureBlend
- glimpsePlugins.texturize
- gnome3.gnome-books
- gnome3.gnome-documents
- gnunet-gtk
- hash-slinger
- hhvm
- ...

  1316 packages skipped due to time constraints:

- Sylk
- _389-ds-base
- adapta-gtk-theme
- adminer
- adtool
- aerc
- afew
- ajour
- almanah
- alot (python38Packages.alot)
- ...

  143 packages built successfully:

- apacheHttpd (apacheHttpdPackages.apacheHttpd ,apacheHttpdPackages_2_4.apacheHttpd ,apacheHttpd_2_4)
- mod_dnssd (apacheHttpdPackages.mod_dnssd)
- apacheHttpdPackages.mod_perl (apacheHttpdPackages_2_4.mod_perl)
- aprutil
- dhcp
- gcr (gnome3.gcr)
- git-remote-gcrypt
- git-secret
- gitRepo
- gnupg (gnupg22)
- gnupg1 (gnupg1compat)
- gpg-mdp
- gpgme
- keychain
- krb5 (krb5Full)
- libblockdev
- ombi
- openldap
- perl532Packages.MozillaLdap
- php73Extensions.bcmath
- php73Extensions.calendar
- php73Extensions.ctype
- php73Extensions.curl
- php73Extensions.dom
- php73Extensions.exif
- php73Extensions.fileinfo
- php73Extensions.filter
- php73Extensions.ftp
- php73Extensions.gd
- php73Extensions.gettext
- php73Extensions.gmp
- php73Extensions.hash
- php73Extensions.iconv
- php73Extensions.imap
- php73Extensions.json
- php73Extensions.ldap
- php73Extensions.mysqli
- php73Extensions.mysqlnd
- php73Extensions.opcache
- php73Extensions.openssl
- php73Extensions.pcntl
- php73Extensions.pdo
- php73Extensions.pdo_mysql
- php73Extensions.pdo_odbc
- php73Extensions.pdo_pgsql
- php73Extensions.pdo_sqlite
- php73Extensions.pgsql
- php73Extensions.posix
- php73Extensions.readline
- php73Extensions.session
- php73Extensions.simplexml
- php73Extensions.soap
- php73Extensions.sockets
- php73Extensions.sodium
- php73Extensions.tokenizer
- php73Extensions.xmlreader
- php73Extensions.xmlwriter
- php73Extensions.zip
- php73Extensions.zlib
- php74Extensions.bcmath
- php74Extensions.calendar
- php74Extensions.ctype
- php74Extensions.curl
- php74Extensions.dom
- php74Extensions.exif
- php74Extensions.fileinfo
- php74Extensions.filter
- php74Extensions.ftp
- php74Extensions.gd
- php74Extensions.gettext
- php74Extensions.gmp
- php74Extensions.iconv
- php74Extensions.imap
- php74Extensions.intl
- php74Extensions.json
- php74Extensions.ldap
- php74Extensions.mbstring
- php74Extensions.mysqli
- php74Extensions.mysqlnd
- php74Extensions.opcache
- php74Extensions.openssl
- php74Extensions.pcntl
- php74Extensions.pdo
- php74Extensions.pdo_mysql
- php74Extensions.pdo_odbc
- php74Extensions.pdo_pgsql
- php74Extensions.pdo_sqlite
- php74Extensions.pgsql
- php74Extensions.posix
- php74Extensions.readline
- php74Extensions.session
- php74Extensions.simplexml
- php74Extensions.soap
- php74Extensions.sockets
- php74Extensions.sodium
- php74Extensions.sqlite3
- php74Extensions.tokenizer
- php74Extensions.xmlreader
- php74Extensions.xmlwriter
- php74Extensions.zip
- php74Extensions.zlib
- php80Extensions.bcmath
- php80Extensions.calendar
- php80Extensions.ctype
- php80Extensions.curl
- php80Extensions.dom
- php80Extensions.exif
- php80Extensions.filter
- php80Extensions.ftp
- php80Extensions.gd
- php80Extensions.gettext
- php80Extensions.gmp
- php80Extensions.iconv
- php80Extensions.imap
- php80Extensions.ldap
- php80Extensions.mysqli
- php80Extensions.mysqlnd
- php80Extensions.openssl
- php80Extensions.pcntl
- php80Extensions.pdo
- php80Extensions.pdo_mysql
- php80Extensions.pdo_odbc
- php80Extensions.pdo_pgsql
- php80Extensions.pdo_sqlite
- php80Extensions.pgsql
- php80Extensions.posix
- php80Extensions.readline
- php80Extensions.session
- php80Extensions.simplexml
- php80Extensions.soap
- php80Extensions.sockets
- php80Extensions.sodium
- php80Extensions.sqlite3
- php80Extensions.tokenizer
- php80Extensions.xmlreader
- php80Extensions.xmlwriter
- php80Extensions.zip
- php80Extensions.zlib
- python38Packages.cccolutils
- python38Packages.pykerberos
- serf
- volume_key
- yadm

  1 suggestion:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

libtool is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/libraries/openldap/default.nix:22:3:
```
   |
22 |   buildInputs = [ openssl cyrus_sasl db libsodium libtool ];
   |   ^
```
