From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.pgvector: init at 0.1.8
Date: Thu, 29 Jun 2023 10:46:12 +0000
Message-ID: <240361.rc1246456708@nixpkgs.nixlore.dev>
In-Reply-To: <240361.patch.4733e42a5a64@nixpkgs.nixlore.dev>
References: <240361@nixpkgs.nixlore.dev> <240361.patch.4733e42a5a64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240361#discussion_r1246456708
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pgvector/default.nix b/pkgs/development/python-modules/pgvector/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  nativeCheckInputs = [
> +    asyncpg
> +    django
> +    (postgresql.withPackages (p: with p; [ pgvector ]))
> +    postgresqlTestHook
> +    psycopg
> +    psycopg2
> +    pytestCheckHook

```suggestion
    pytest-asyncio
    pytestCheckHook
```

because currently we are skipping at least one async test case.

```
pgvector> =============================== warnings summary ===============================
pgvector> ../../nix/store/hzv8xjxk35i72jrljvjhl9y5i00vnsqn-python3.10-pytest-7.2.1/lib/python3.10/site-packages/_pytest/config/__init__.py:1294
pgvector>   /nix/store/hzv8xjxk35i72jrljvjhl9y5i00vnsqn-python3.10-pytest-7.2.1/lib/python3.10/site-packages/_pytest/config/__init__.py:1294: PytestConfigWarning: Unknown config option: asyncio_mode
pgvector>   
pgvector>     self._warn_or_fail_if_strict(f"Unknown config option: {key}\n")
pgvector> 
pgvector> tests/test_asyncpg.py:9
pgvector>   /build/source/tests/test_asyncpg.py:9: PytestUnknownMarkWarning: Unknown pytest.mark.asyncio - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
pgvector>     @pytest.mark.asyncio
pgvector> 
pgvector> tests/test_psycopg.py:75
pgvector>   /build/source/tests/test_psycopg.py:75: PytestUnknownMarkWarning: Unknown pytest.mark.asyncio - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
pgvector>     @pytest.mark.asyncio
pgvector> 
pgvector> tests/test_asyncpg.py::TestAsyncpg::test_works
pgvector> tests/test_psycopg.py::TestPsycopg::test_async
pgvector>   /nix/store/hzv8xjxk35i72jrljvjhl9y5i00vnsqn-python3.10-pytest-7.2.1/lib/python3.10/site-packages/_pytest/python.py:184: PytestUnhandledCoroutineWarning: async def functions are not natively supported and have been skipped.
pgvector>   You need to install a suitable plugin for your async framework, for example:
pgvector>     - anyio
pgvector>     - pytest-asyncio
pgvector>     - pytest-tornasync
pgvector>     - pytest-trio
pgvector>     - pytest-twisted
pgvector>     warnings.warn(PytestUnhandledCoroutineWarning(msg.format(nodeid)))
pgvector> 
pgvector> -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
