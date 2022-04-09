From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.asn1crypto: 1.4.0 -> 1.5.1
Date: Sat, 09 Apr 2022 23:36:02 +0000
Message-ID: <168024.c1094141463@nixpkgs.nixlore.dev>
In-Reply-To: <168024@nixpkgs.nixlore.dev>
References: <168024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168024#issuecomment-1094141463
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the summary of failures from `testing.postgresql`, the only package failing:

```
=========================== short test summary info ============================
FAILED tests/test_postgresql.py::TestPostgresql::test_skipIfNotFound_found - ...
FAILED tests/test_postgresql.py::TestPostgresql::test_skipIfNotFound_notfound
FAILED tests/test_postgresql.py::TestPostgresql::test_skipIfNotInstalled_found
FAILED tests/test_postgresql.py::TestPostgresql::test_skipIfNotInstalled_notfound
FAILED tests/test_postgresql.py::TestPostgresql::test_skipIfNotInstalled_with_args_found
FAILED tests/test_postgresql.py::TestPostgresql::test_skipIfNotInstalled_with_args_notfound
```

In summary, all of them are `AttributeError: module 'collections' has no attribute 'Callable'`. This seems to be related with the lack of compatibility with Python 3.10, which makes sense as `testing-postgresql` hasn't been updated since 2017.

Indeed, if I build `testing-postgresql` on version 3.9 from master, it builds fine, but on version 3.10 it fails completely because of the tests.
