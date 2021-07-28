From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: preload sqlcipher library from nixpkgs
Date: Wed, 28 Jul 2021 19:45:18 +0000
Message-ID: <131843.c888573757@nixpkgs.nixlore.dev>
In-Reply-To: <131843@nixpkgs.nixlore.dev>
References: <131843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131843#issuecomment-888573757
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@primeos I looked into it a bit more now. Signal maintains their own fork of `better-sqlite3`, the only substantial change is this commit https://github.com/signalapp/better-sqlite3/commit/5acdaf9d035388b6736f50d96dc8b034219a367e where they replace the sqlite source code with the sqlcipher source. I've downloaded the sqlcipher source tarball they have there:

```❯ rg "CIPHER_VERSION_NUMBER"
21451:#define CIPHER_VERSION_NUMBER 4.4.3
```

This is the same version as the sqlcipher package in nixpkgs. Apart from that their build has more features enabled than we're currently using for the sqlcipher package. 

Theirs:

```
    'SQLITE_LIKE_DOESNT_MATCH_BLOBS',
    'SQLITE_THREADSAFE=2',
    'SQLITE_USE_URI=0',
    'SQLITE_DEFAULT_MEMSTATUS=0',
    'SQLITE_OMIT_DEPRECATED',
    'SQLITE_OMIT_GET_TABLE',
    'SQLITE_OMIT_TCL_VARIABLE',
    'SQLITE_OMIT_PROGRESS_CALLBACK',
    'SQLITE_OMIT_SHARED_CACHE',
    'SQLITE_TRACE_SIZE_LIMIT=32',
    'SQLITE_DEFAULT_CACHE_SIZE=-16000',
    'SQLITE_DEFAULT_FOREIGN_KEYS=1',
    'SQLITE_DEFAULT_WAL_SYNCHRONOUS=1',
    'SQLITE_ENABLE_COLUMN_METADATA',
    'SQLITE_ENABLE_UPDATE_DELETE_LIMIT',
    'SQLITE_ENABLE_STAT4',
    'SQLITE_ENABLE_FTS5',
    'SQLITE_ENABLE_JSON1',
    'SQLITE_ENABLE_RTREE',
    'SQLITE_INTROSPECTION_PRAGMAS',

    # SQLCipher-specific options
    'SQLITE_HAS_CODEC',
    'SQLITE_TEMP_STORE=2',
    'SQLITE_SECURE_DELETE',
```

Ours:
```
    "-DSQLITE_ENABLE_COLUMN_METADATA=1"
    "-DSQLITE_ENABLE_FTS5"
    "-DSQLITE_ENABLE_JSON1"
    "-DSQLITE_ENABLE_UNLOCK_NOTIFY=1"
    "-DSQLITE_HAS_CODEC"
    "-DSQLITE_SECURE_DELETE=1"
```

I have been using Signal for the past hours and everything seems to be working fine so far.

> Also: I'd like to have a dedicated maintainer for `sqlcipher` in Nixpkgs. I can (co-)maintain it but I'd like to have a second maintainer, if possible.

I have never used `sqlcipher` and only looked into it now to fix this Signal issue. I am OK with being added as co-maintainer but just wanted to let you know I barely know anything about these packages :P
