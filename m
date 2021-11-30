From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite: 3.36.0 -> 3.37.0
Date: Tue, 30 Nov 2021 09:11:36 +0000
Message-ID: <147638.c982432073@nixpkgs.nixlore.dev>
In-Reply-To: <147638@nixpkgs.nixlore.dev>
References: <147638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147638#issuecomment-982432073
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`perlPackages.DBDSQLite` seems to fail after this update (unless I bisected it wrong):

```
$ nix build -f. perlPackages.DBDSQLite -L
...
perl5.34.0-DBD-SQLite> t/51_table_column_metadata.t .......................... 1/?
perl5.34.0-DBD-SQLite> #   Failed test 'data type is correct'
perl5.34.0-DBD-SQLite> #   at t/51_table_column_metadata.t line 22.
perl5.34.0-DBD-SQLite> #          got: 'INTEGER'
perl5.34.0-DBD-SQLite> #     expected: 'integer'
perl5.34.0-DBD-SQLite> #   Failed test 'data type is correct'
perl5.34.0-DBD-SQLite> #   at t/51_table_column_metadata.t line 22.
perl5.34.0-DBD-SQLite> #          got: 'INTEGER'
perl5.34.0-DBD-SQLite> #     expected: 'integer'
perl5.34.0-DBD-SQLite> # Looks like you failed 2 tests of 32.
perl5.34.0-DBD-SQLite> t/51_table_column_metadata.t .......................... Dubious, test returned 2 (wstat 512, 0x200)
perl5.34.0-DBD-SQLite> Failed 2/32 subtests
```
