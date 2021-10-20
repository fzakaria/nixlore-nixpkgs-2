From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Build Perl with GDBM
Date: Wed, 20 Oct 2021 13:43:42 +0000
Message-ID: <142105.c947681702@nixpkgs.nixlore.dev>
In-Reply-To: <142105@nixpkgs.nixlore.dev>
References: <142105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142105#issuecomment-947681702
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Noticed that `pkgsStatic.perl` doesn't build:

```
$ nix-build -A pkgsStatic.perl
[...]

/nix/store/i78i4hn0zzrirfapv0pg35yhi5gbprp4-x86_64-unknown-linux-musl-binutils-2.35.1/bin/x86_64-unknown-linux-musl-ld: lib/auto/NDBM_File/NDBM_File.a(NDBM_File.o): in function `XS_NDBM_File_clearerr':
NDBM_File.c:(.text+0x24f): undefined reference to `dbm_clearerr'
/nix/store/i78i4hn0zzrirfapv0pg35yhi5gbprp4-x86_64-unknown-linux-musl-binutils-2.35.1/bin/x86_64-unknown-linux-musl-ld: lib/auto/NDBM_File/NDBM_File.a(NDBM_File.o): in function `XS_NDBM_File_error':
NDBM_File.c:(.text+0x35a): undefined reference to `dbm_error'
/nix/store/i78i4hn0zzrirfapv0pg35yhi5gbprp4-x86_64-unknown-linux-musl-binutils-2.35.1/bin/x86_64-unknown-linux-musl-ld: lib/auto/NDBM_File/NDBM_File.a(NDBM_File.o): in function `XS_NDBM_File_NEXTKEY':
NDBM_File.c:(.text+0x4b9): undefined reference to `dbm_nextkey'
/nix/store/i78i4hn0zzrirfapv0pg35yhi5gbprp4-x86_64-unknown-linux-musl-binutils-2.35.1/bin/x86_64-unknown-linux-musl-ld: lib/auto/NDBM_File/NDBM_File.a(NDBM_File.o): in function `XS_NDBM_File_FIRSTKEY':
NDBM_File.c:(.text+0x6d9): undefined reference to `dbm_firstkey'
/nix/store/i78i4hn0zzrirfapv0pg35yhi5gbprp4-x86_64-unknown-linux-musl-binutils-2.35.1/bin/x86_64-unknown-linux-musl-ld: lib/auto/NDBM_File/NDBM_File.a(NDBM_File.o): in function `XS_NDBM_File_DELETE':
NDBM_File.c:(.text+0xa6f): undefined reference to `dbm_delete'
/nix/store/i78i4hn0zzrirfapv0pg35yhi5gbprp4-x86_64-unknown-linux-musl-binutils-2.35.1/bin/x86_64-unknown-linux-musl-ld: lib/auto/NDBM_File/NDBM_File.a(NDBM_File.o): in function `XS_NDBM_File_STORE':
NDBM_File.c:(.text+0xf54): undefined reference to `dbm_store'
/nix/store/i78i4hn0zzrirfapv0pg35yhi5gbprp4-x86_64-unknown-linux-musl-binutils-2.35.1/bin/x86_64-unknown-linux-musl-ld: lib/auto/NDBM_File/NDBM_File.a(NDBM_File.o): in function `XS_NDBM_File_FETCH':
NDBM_File.c:(.text+0x13cb): undefined reference to `dbm_fetch'
/nix/store/i78i4hn0zzrirfapv0pg35yhi5gbprp4-x86_64-unknown-linux-musl-binutils-2.35.1/bin/x86_64-unknown-linux-musl-ld: lib/auto/NDBM_File/NDBM_File.a(NDBM_File.o): in function `XS_NDBM_File_DESTROY':
NDBM_File.c:(.text+0x164a): undefined reference to `dbm_close'
/nix/store/i78i4hn0zzrirfapv0pg35yhi5gbprp4-x86_64-unknown-linux-musl-binutils-2.35.1/bin/x86_64-unknown-linux-musl-ld: lib/auto/NDBM_File/NDBM_File.a(NDBM_File.o): in function `XS_NDBM_File_TIEHASH':
NDBM_File.c:(.text+0x17bd): undefined reference to `dbm_open'
collect2: error: ld returned 1 exit status
make[1]: *** [Makefile:148: perl] Error 1
make[1]: Leaving directory '/build/perl-5.34.0'
make: *** [Makefile:81: all] Error 2
builder for '/nix/store/4jzhx3nf6zbqs3m9p9ml58aydnykvn64-perl-5.34.0-x86_64-unknown-linux-musl.drv' failed with exit code 2
error: build of '/nix/store/4jzhx3nf6zbqs3m9p9ml58aydnykvn64-perl-5.34.0-x86_64-unknown-linux-musl.drv' failed

```
