From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] duckdb: 0.9.0 -> 0.9.1
Date: Wed, 11 Oct 2023 14:34:19 +0000
Message-ID: <260423.c1757828276@nixpkgs.nixlore.dev>
In-Reply-To: <260423@nixpkgs.nixlore.dev>
References: <260423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260423#issuecomment-1757828276
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Indeed, the extension loading thing perhaps affected me locally when running `nixpkgs-review`
> 
> ```
> error: builder for '/nix/store/lkcxqlnmax4p3rcr8zx59ig11vnfh1rr-python3.11-ibis-framework-6.1.0.drv' failed with exit code 1;
[...]
> FAILED ibis/backends/duckdb/tests/test_register.py::test_attach_sqlite - duckdb.duckdb.IOException: IO Error: Failed to download extension "sqlite_s...

does osx run without a network? It's possible that the extension was not available yet, i downloaded the OSX [sqlite_scanner.duckdb_extension.gz](http://extensions.duckdb.org/v0.9.1/osx_arm64/sqlite_scanner.duckdb_extension.gz) and looking at the timestamp of that file set by wget is Wed Oct 11 13:38:13 UTC 2023 so it is possible the extension did not exist when you tried.

good to know that the autoload / autoinstall flags will download and install the extension -- i thought it was more limited to just the [non-bundled in-tree ones](https://github.com/duckdb/duckdb/blob/v0.9.1/scripts/generate_extensions_function.py#L298).

```sql
set autoinstall_known_extensions=true;
set autoload_known_extensions=true;
from duckdb_extensions() where extension_name = 'sqlite_scanner';
attach '/tmp/test.sqlite3' as sl3;
from duckdb_extensions() where extension_name = 'sqlite_scanner';
```
downloads the ext into `~/.duckdb/extensions/v0.9.1/...` and loads it.
