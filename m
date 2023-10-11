From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] duckdb: 0.9.0 -> 0.9.1
Date: Wed, 11 Oct 2023 15:42:13 +0000
Message-ID: <260423.c1757987152@nixpkgs.nixlore.dev>
In-Reply-To: <260423@nixpkgs.nixlore.dev>
References: <260423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260423#issuecomment-1757987152
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Built `python311Packages.ibis-framework` again in your branch and got the same error, seemingly when trying to grab https://storage.googleapis.com/ibis-examples/data/stormer.csv.gz, but I can download that file separately.
> 
[...]
> 
> (Not an expert on what environment or capabilities Nix has on MacOS, but I do have the sandbox enabled.)


hmm. in `test_register.py` in the `ibis-framework` package i see some tests marked like:

```python
@pytest.mark.xfail(
    LINUX and SANDBOXED,
    reason="nix on linux cannot download duckdb extensions or data due to sandboxing",
    raises=duckdb.IOException,
)
def test_register_sqlite(con, tmp_path):
    path = tmp_path / "test.db"

    sqlite_con = sqlite3.connect(str(path))
    sqlite_con.execute("CREATE TABLE t AS SELECT 1 a UNION SELECT 2 UNION SELECT 3")
    ft = con.register(f"sqlite://{path}", "t")
    assert ft.count().execute()
```

so [pytest.mark.xfail](https://docs.pytest.org/en/7.3.x/reference/reference.html#pytest-mark-xfail-ref) seems like it expects a failure when running linux in a sandbox, but would report the failure for osx when running in sandbox mode. it looks like stormer.csv.gz is downloaded as part of the ibis.examples collection in `test_examples.py:test_load_examples` and the `LINUX and SANDBOXED` condition in pytest.mark.xfail decorator is there as well.

to me it seems like those tests are not meant to pass on osx in sandbox mode -- the 0.9.0 PR https://github.com/NixOS/nixpkgs/pull/257452 passed for the ibis stuff in sandbox mode?
