From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-21.11] sqlcipher: enable JSON1 extension
Date: Sat, 15 Jan 2022 10:20:44 +0000
Message-ID: <155006.c1013657238@nixpkgs.nixlore.dev>
In-Reply-To: <155006@nixpkgs.nixlore.dev>
References: <155006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155006#issuecomment-1013657238
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Breaking Linux builds of sqlcipher. I had the same error on x64 running a nixpkgs-review

```session
  libtool: link: gcc -DSQLITE_SOUNDEX -DSQLITE_SECURE_DELETE -DSQLITE_MAX_VARIABLE_NUMBER=250000 -DSQLITE_MAX_EXPR_DEPTH=10000 -DSQLITE_HAS_CODEC -DSQLCIPHER_CRYPTO_OPENSSL -DSQLITE_OS_UNIX=1 -I. -I/build/source/src -I/build/source/ext/rtree -I/build/source/ext/icu -I/build/source/ext/fts3 -I/build/source/ext/async -I/build/source/ext/session -I/build/source/ext/userauth -D_HAVE_SQLITE_CONFIG_H -DBUILD_sqlite -DNDEBUG -I/nix/store/8qdqimrmnx6095sc0x0iir09sjq8q4zd-tcl-8.6.11/include -DSQLITE_THREADSAFE=1 -DSQLITE_ENABLE_COLUMN_METADATA -DSQLITE_ENABLE_DBSTAT_VTAB -DSQLITE_ENABLE_JSON1 -DSQLITE_ENABLE_FTS3 -DSQLITE_ENABLE_FTS3_PARENTHESIS -DSQLITE_ENABLE_FTS3_TOKENIZER -DSQLITE_ENABLE_FTS4 -DSQLITE_ENABLE_FTS5 -DSQLITE_ENABLE_RTREE -DSQLITE_ENABLE_STMT_SCANSTATUS -DSQLITE_ENABLE_UNLOCK_NOTIFY -DSQLITE_HAVE_ZLIB=1 -DHAVE_READLINE=1 -I/nix/store/li20l5xibk4vwyab9jaqsppay79jp7xx-readline-6.3p08-dev/include -DHAVE_EDITLINE=0 -DSQLITE_ENABLE_JSON1 -DSQLITE_ENABLE_FTS4 -DSQLITE_ENABLE_RTREE -DSQLITE_ENABLE_EXPLAIN_COMMENTS -DSQLITE_ENABLE_UNKNOWN_SQL_FUNCTION -DSQLITE_ENABLE_STMTVTAB -DSQLITE_ENABLE_DBPAGE_VTAB -DSQLITE_ENABLE_DBSTAT_VTAB -DSQLITE_ENABLE_BYTECODE_VTAB -DSQLITE_ENABLE_OFFSET_SQL_FUNC -DSQLITE_ENABLE_DESERIALIZE -o sqlcipher shell.c sqlite3.c  -lreadline -lncurses -ldl -lz -lcrypto -lpthread -Wl,-rpath -Wl,/nix/store/p6v45sy85lwvh3yrniinqgill09xfygb-sqlcipher-4.4.3/lib
  /nix/store/hwjfmjmdj72045gk3b843x46qj5vnys1-binutils-2.35.2/bin/ld: /build/ccj0ro93.o: in function `fts5Bm25Function':
  sqlite3.c:(.text+0x53293): undefined reference to `log'
  collect2: error: ld returned 1 exit status
  make: *** [Makefile:678: sqlcipher] Error 1
```
