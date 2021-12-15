From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pgadmin: can't install, depends on outdated openssl version
Date: Wed, 15 Dec 2021 15:37:32 +0000
Message-ID: <150842.c994909603@nixpkgs.nixlore.dev>
In-Reply-To: <150842@nixpkgs.nixlore.dev>
References: <150842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150842#issuecomment-994909603
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@WolfangAukang , thanks for replying.

Surely, when setting `NIXPKGS_ALLOW_INSECURE=1` installation moves forward, but the problem is that it uses old 1.0.2 openssl version instead default up-to-date 1.1.1 version.
I looks very strange to me that it chooses 1.0.2 over default 1.1.1 version.

Anyway, `NIXPKGS_ALLOW_INSECURE=1   nix-shell -p pgadmin` fails with

```
g++ -DHAVE_CONFIG_H -I. -I.. -I../pgadmin/include/libssh2  -DDATA_DIR=\"/nix/store/f96kmrphq202s52zgazscy66cwq65kh8-pgadmin3-1.22.2/share/pgadmin3/\" -I../pgadmin/include -I../pgadmin/include/libssh2   -I/nix/store/3sj1pp1zn33ylzcflri1pai46xwgpq4c-postgresql-13.4/include -I/nix/store/3sj1pp1zn33ylzcflri1pai46xwgpq4c-postgresql-13.4/include/server -I/nix/store/3sj1pp1zn33ylzcflri1pai46xwgpq4c-postgresql-13.4/include -DPG_SSL -DHAVE_CONNINFO_PARSE -I/nix/store/c6qywfz27qqvsrjb4lzrsw38vaid33xc-wxGTK-2.8.12.1/lib/wx/include/gtk2-unicode-release-2.8 -I/nix/store/c6qywfz27qqvsrjb4lzrsw38vaid33xc-wxGTK-2.8.12.1/include/wx-2.8 -D_FILE_OFFSET_BITS=64 -D_LARGE_FILES -D__WXGTK__ -DEMBED_XRC -I/nix/store/jaw6h3zvnwlyl1jajdi0nbalwyq9f0v6-libxml2-2.9.12-dev/include/libxml2 -I/nix/store/jaw6h3zvnwlyl1jajdi0nbalwyq9f0v6-libxml2-2.9.12-dev/include/libxml2 -I/nix/store/pdx5aalil5nfvg9lv8ffpmhbnjq132n5-libxslt-1.1.34-dev/include -DHAVE_OPENSSL_CRYPTO -DLIBSSH2_OPENSSL  -O2 -c -o frm/frmMainConfig.o frm/frmMainConfig.cpp
In file included from frm/frmEditGrid.cpp:18:
frm/frmEditGrid.cpp: In constructor 'sqlTable::sqlTable(pgConn*, pgQueryThread*, const wxString&, OID, bool, const wxString&, char)':
../pgadmin/include/utils/pgDefs.h:22:46: error: narrowing conversion of '-43' from 'long int' to 'long unsigned int' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wnarrowing-Wnarrowing8;;]
   22 | #define PGOID_TYPE_SERIAL8                  -43L
      |                                              ^~~
frm/frmEditGrid.cpp:2397:10: note: in expansion of macro 'PGOID_TYPE_SERIAL8'
 2397 |     case PGOID_TYPE_SERIAL8:
      |          ^~~~~~~~~~~~~~~~~~
../pgadmin/include/utils/pgDefs.h:23:46: error: narrowing conversion of '-44' from 'long int' to 'long unsigned int' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wnarrowing-Wnarrowing8;;]
   23 | #define PGOID_TYPE_SERIAL2                  -44L
      |                                              ^~~
frm/frmEditGrid.cpp:2401:10: note: in expansion of macro 'PGOID_TYPE_SERIAL2'
 2401 |     case PGOID_TYPE_SERIAL2:
      |          ^~~~~~~~~~~~~~~~~~
../pgadmin/include/utils/pgDefs.h:21:46: error: narrowing conversion of '-42' from 'long int' to 'long unsigned int' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wnarrowing-Wnarrowing8;;]
   21 | #define PGOID_TYPE_SERIAL                   -42L
      |                                              ^~~
frm/frmEditGrid.cpp:2405:10: note: in expansion of macro 'PGOID_TYPE_SERIAL'
 2405 |     case PGOID_TYPE_SERIAL:
      |          ^~~~~~~~~~~~~~~~~
make[3]: *** [Makefile:5568: frm/frmEditGrid.o] Error 1
make[3]: *** Waiting for unfinished jobs....
make[3]: Leaving directory '/build/pgadmin3-1.22.2/pgadmin'
make[2]: *** [Makefile:3568: all] Error 2
make[2]: Leaving directory '/build/pgadmin3-1.22.2/pgadmin'
make[1]: *** [Makefile:592: all-recursive] Error 1
make[1]: Leaving directory '/build/pgadmin3-1.22.2'
make: *** [Makefile:477: all] Error 2
builder for '/nix/store/r2xgpjv5vwfyqk2qnbrgp1rgfrfglkgr-pgadmin3-1.22.2.drv' failed with exit code 2
error: build of '/nix/store/r2xgpjv5vwfyqk2qnbrgp1rgfrfglkgr-pgadmin3-1.22.2.drv' failed

```
