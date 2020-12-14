From: "meatcar" <meatcar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.sqlite-utils: depend on sqlite-fts4
Date: Mon, 14 Dec 2020 19:17:59 +0000
Message-ID: <104253.c744653659@nixpkgs.nixlore.dev>
In-Reply-To: <104253@nixpkgs.nixlore.dev>
References: <104253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104253#issuecomment-744653659
X-GitHub-Login: meatcar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @kisik21, I've reworded the commit.

I've also tracked down the cause for the failing tests, its due to an update of sqlite from 3.33 to 3.34. The tests fail at cfc56fb90bed519da166a9d440204b0dd7a6b6aa, and pass at the immediately previous e4d17dc558f (after waiting for 150 packages to rebuild overnight). I've opened an issue upstream (https://github.com/simonw/sqlite-utils/issues/209), and disabled the failing two tests for now.

Testing this tool is straight forward:
```
$ cp /nix/var/nix/db/db.sqlite /tmp/db.sqlite
$ ./result/bin/sqlite-utils enable-fts --fts4 /tmp/db.sqlite ValidPaths path
$ ./result/bin/sqlite-utils search /tmp/db.sqlite ValidPaths firefox
```

Also `optimize` still works, I think it only fails for the contrived example in the tests because the entire DB is set up for full-text searching.
```
$ find /tmp/db.sqlite -printf '%s'
46256128
$ ./result/bin/sqlite-utils optimize /tmp/db.sqlite
$ find /tmp/db.sqlite -printf '%s'
30429184
```
