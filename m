From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] postgresql: Remove dev dependencies from closure
Date: Sun, 10 Dec 2023 00:13:57 +0000
Message-ID: <179962.c1848790482@nixpkgs.nixlore.dev>
In-Reply-To: <179962@nixpkgs.nixlore.dev>
References: <179962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179962#issuecomment-1848790482
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weirdly, `python310Packages.psycopg` tests fail non-deterministically (first I thought the dev commit was responsible but I have since managed to build it without errors so I am not sure):
```
_______________________ test_leak[asyncio-dict_row-iter] _______________________

aconn_cls = <class 'psycopg.AsyncConnection'>
dsn = 'host=/build/run/postgresql user=psycopg'
faker = <tests.fix_faker.Faker object at 0x7fffb096a680>, fetch = 'iter'
row_factory = <function dict_row at 0x7fffb34784c0>

    @pytest.mark.slow
    @pytest.mark.parametrize("fetch", ["one", "many", "all", "iter"])
    @pytest.mark.parametrize("row_factory", ["tuple_row", "dict_row", "namedtuple_row"])
    async def test_leak(aconn_cls, dsn, faker, fetch, row_factory):
        faker.choose_schema(ncols=5)
        faker.make_records(10)
        row_factory = getattr(rows, row_factory)
    
        async def work():
            async with await aconn_cls.connect(dsn) as conn, conn.transaction(
                force_rollback=True
            ):
                async with psycopg.AsyncClientCursor(conn, row_factory=row_factory) as cur:
                    await cur.execute(faker.drop_stmt)
                    await cur.execute(faker.create_stmt)
                    async with faker.find_insert_problem_async(conn):
                        await cur.executemany(faker.insert_stmt, faker.records)
                    await cur.execute(faker.select_stmt)
    
                    if fetch == "one":
                        while True:
                            tmp = await cur.fetchone()
                            if tmp is None:
                                break
                    elif fetch == "many":
                        while True:
                            tmp = await cur.fetchmany(3)
                            if not tmp:
                                break
                    elif fetch == "all":
                        await cur.fetchall()
                    elif fetch == "iter":
                        async for rec in cur:
                            pass
    
        n = []
        gc_collect()
        for i in range(3):
            await work()
            gc_collect()
            n.append(gc_count())
    
>       assert n[0] == n[1] == n[2], f"objects leaked: {n[1] - n[0]}, {n[2] - n[1]}"
E       AssertionError: objects leaked: 1, -1
E       assert 216420 == 216421

tests/test_client_cursor_async.py:680: AssertionError
=========================== short test summary info ============================
FAILED tests/test_copy_async.py::test_copy_to_leaks[asyncio-rows-Format.BINARY-True] - AssertionError: objects leaked: 1, -1
FAILED tests/test_copy_async.py::test_copy_to_leaks[asyncio-rows-Format.TEXT-False] - AssertionError: objects leaked: -1, 0
FAILED tests/test_copy_async.py::test_copy_from_leaks[asyncio-Format.TEXT-False] - AssertionError: objects leaked: -1, 0
FAILED tests/test_copy_async.py::test_copy_to_leaks[asyncio-iter-Format.BINARY-True] - AssertionError: objects leaked: -1, 0
FAILED tests/test_copy_async.py::test_copy_to_leaks[asyncio-read-Format.TEXT-False] - AssertionError: objects leaked: 1, -1
FAILED tests/test_copy_async.py::test_copy_to_leaks[asyncio-read-Format.BINARY-True] - AssertionError: objects leaked: 0, 1
FAILED tests/test_copy_async.py::test_copy_to_leaks[asyncio-rows-Format.TEXT-True] - AssertionError: objects leaked: 0, 1
FAILED tests/test_copy_async.py::test_copy_to_leaks[asyncio-row-Format.TEXT-False] - AssertionError: objects leaked: 1, -1
FAILED tests/test_copy_async.py::test_copy_to_leaks[asyncio-read-Format.TEXT-True] - AssertionError: objects leaked: -1, 0
FAILED tests/test_copy_async.py::test_copy_to_leaks[asyncio-iter-Format.TEXT-False] - AssertionError: objects leaked: 0, 1
FAILED tests/test_copy_async.py::test_copy_to_leaks[asyncio-row-Format.BINARY-True] - AssertionError: objects leaked: 0, 1
FAILED tests/test_copy_async.py::test_copy_to_leaks[asyncio-row-Format.TEXT-True] - AssertionError: objects leaked: 0, 1
FAILED tests/test_cursor_async.py::test_leak[asyncio-tuple_row-iter-Format.BINARY-b] - AssertionError: objects leaked: -1, 0
FAILED tests/test_cursor_async.py::test_leak[asyncio-dict_row-iter-Format.BINARY-b] - AssertionError: objects leaked: 0, 1
FAILED tests/test_cursor_async.py::test_leak[asyncio-dict_row-iter-Format.TEXT-b] - AssertionError: objects leaked: 1, -1
FAILED tests/test_cursor_async.py::test_leak[asyncio-tuple_row-all-Format.TEXT-t] - AssertionError: objects leaked: 0, 1
FAILED tests/test_cursor_async.py::test_leak[asyncio-dict_row-iter-Format.BINARY-s] - AssertionError: objects leaked: 0, 1
FAILED tests/test_cursor_async.py::test_leak[asyncio-namedtuple_row-many-Format.TEXT-b] - AssertionError: objects leaked: 1, -1
FAILED tests/test_cursor_async.py::test_leak[asyncio-tuple_row-many-Format.BINARY-s] - AssertionError: objects leaked: 0, 1
FAILED tests/test_cursor_async.py::test_leak[asyncio-tuple_row-one-Format.TEXT-b] - AssertionError: objects leaked: 1, -1
FAILED tests/test_cursor_async.py::test_leak[asyncio-namedtuple_row-many-Format.BINARY-b] - AssertionError: objects leaked: 0, 1
FAILED tests/test_cursor_async.py::test_leak[asyncio-tuple_row-iter-Format.BINARY-s] - AssertionError: objects leaked: 0, 1
FAILED tests/test_cursor_async.py::test_leak[asyncio-tuple_row-iter-Format.TEXT-b] - AssertionError: objects leaked: -1, 0
FAILED tests/test_cursor_async.py::test_leak[asyncio-namedtuple_row-all-Format.TEXT-t] - AssertionError: objects leaked: 1, -1
FAILED tests/test_cursor_async.py::test_leak[asyncio-dict_row-iter-Format.TEXT-s] - AssertionError: objects leaked: 1, -1
FAILED tests/test_cursor_async.py::test_leak[asyncio-dict_row-one-Format.TEXT-s] - AssertionError: objects leaked: 0, 1
FAILED tests/test_cursor_async.py::test_leak[asyncio-tuple_row-all-Format.TEXT-s] - AssertionError: objects leaked: -1, 0
FAILED tests/test_cursor_async.py::test_leak[asyncio-tuple_row-all-Format.TEXT-b] - AssertionError: objects leaked: 1, -1
FAILED tests/test_cursor_async.py::test_leak[asyncio-tuple_row-iter-Format.TEXT-s] - AssertionError: objects leaked: 0, 1
FAILED tests/test_cursor_async.py::test_leak[asyncio-namedtuple_row-many-Format.TEXT-s] - AssertionError: objects leaked: -1, 0
FAILED tests/test_cursor_async.py::test_leak[asyncio-tuple_row-all-Format.BINARY-s] - AssertionError: objects leaked: 0, 1
FAILED tests/test_cursor_async.py::test_leak[asyncio-namedtuple_row-one-Format.TEXT-s] - AssertionError: objects leaked: 0, 1
FAILED tests/test_cursor_async.py::test_leak[asyncio-dict_row-iter-Format.BINARY-t] - AssertionError: objects leaked: -1, 0
FAILED tests/test_cursor_async.py::test_leak[asyncio-tuple_row-iter-Format.BINARY-t] - AssertionError: objects leaked: -1, 0
FAILED tests/test_cursor_async.py::test_leak[asyncio-tuple_row-all-Format.BINARY-b] - AssertionError: objects leaked: -1, 0
FAILED tests/test_cursor_async.py::test_leak[asyncio-namedtuple_row-all-Format.TEXT-s] - AssertionError: objects leaked: 1, -1
FAILED tests/test_cursor_async.py::test_leak[asyncio-dict_row-many-Format.TEXT-s] - AssertionError: objects leaked: 1, -1
FAILED tests/test_cursor_async.py::test_leak[asyncio-tuple_row-all-Format.BINARY-t] - AssertionError: objects leaked: 1, -1
FAILED tests/test_cursor_async.py::test_leak[asyncio-tuple_row-one-Format.BINARY-b] - AssertionError: objects leaked: 1, -1
FAILED tests/test_cursor_async.py::test_leak[asyncio-dict_row-iter-Format.TEXT-t] - AssertionError: objects leaked: 0, 1
FAILED tests/test_cursor_async.py::test_leak[asyncio-dict_row-all-Format.TEXT-t] - AssertionError: objects leaked: -1, 0
FAILED tests/test_cursor_async.py::test_leak[asyncio-tuple_row-many-Format.TEXT-s] - AssertionError: objects leaked: 1, -1
FAILED tests/test_cursor_async.py::test_leak[asyncio-dict_row-all-Format.TEXT-b] - AssertionError: objects leaked: 1, -1
FAILED tests/test_cursor_async.py::test_leak[asyncio-dict_row-all-Format.BINARY-s] - AssertionError: objects leaked: 1, -1
FAILED tests/test_cursor_async.py::test_leak[asyncio-dict_row-all-Format.BINARY-b] - AssertionError: objects leaked: -1, 0
FAILED tests/test_cursor_async.py::test_leak[asyncio-namedtuple_row-one-Format.BINARY-b] - AssertionError: objects leaked: 0, 1
FAILED tests/test_cursor_async.py::test_leak[asyncio-tuple_row-many-Format.TEXT-t] - AssertionError: objects leaked: -1, 0
FAILED tests/test_cursor_async.py::test_leak[asyncio-tuple_row-iter-Format.TEXT-t] - AssertionError: objects leaked: 1, -1
FAILED tests/test_cursor_async.py::test_leak[asyncio-dict_row-all-Format.BINARY-t] - AssertionError: objects leaked: -1, 0
FAILED tests/test_cursor_async.py::test_leak[asyncio-dict_row-one-Format.TEXT-t] - AssertionError: objects leaked: 1, -1
FAILED tests/test_cursor_async.py::test_leak[asyncio-tuple_row-many-Format.BINARY-b] - AssertionError: objects leaked: -1, 0
FAILED tests/test_cursor_async.py::test_leak[asyncio-namedtuple_row-many-Format.BINARY-t] - AssertionError: objects leaked: -1, 0
FAILED tests/test_cursor_async.py::test_leak[asyncio-dict_row-one-Format.BINARY-b] - AssertionError: objects leaked: 1, -1
FAILED tests/test_cursor_async.py::test_leak[asyncio-namedtuple_row-one-Format.TEXT-b] - AssertionError: objects leaked: -1, 0
FAILED tests/test_cursor_async.py::test_leak[asyncio-namedtuple_row-iter-Format.BINARY-s] - AssertionError: objects leaked: 1, -1
FAILED tests/test_cursor_async.py::test_leak[asyncio-namedtuple_row-iter-Format.TEXT-b] - AssertionError: objects leaked: 1, -1
FAILED tests/test_cursor_async.py::test_leak[asyncio-namedtuple_row-iter-Format.BINARY-t] - AssertionError: objects leaked: 0, 1
FAILED tests/test_cursor_async.py::test_leak[asyncio-tuple_row-one-Format.BINARY-t] - AssertionError: objects leaked: 1, -1
FAILED tests/test_cursor_async.py::test_leak[asyncio-namedtuple_row-one-Format.TEXT-t] - AssertionError: objects leaked: 0, 1
FAILED tests/test_cursor_async.py::test_leak[asyncio-namedtuple_row-all-Format.BINARY-s] - AssertionError: objects leaked: -1, 0
FAILED tests/test_cursor_async.py::test_leak[asyncio-namedtuple_row-one-Format.BINARY-s] - AssertionError: objects leaked: 1, -1
FAILED tests/test_cursor_async.py::test_leak[asyncio-dict_row-many-Format.TEXT-b] - AssertionError: objects leaked: 1, -1
FAILED tests/test_cursor_async.py::test_leak[asyncio-namedtuple_row-many-Format.BINARY-s] - AssertionError: objects leaked: 0, 1
FAILED tests/test_cursor_async.py::test_leak[asyncio-namedtuple_row-iter-Format.TEXT-t] - AssertionError: objects leaked: -1, 0
FAILED tests/test_cursor_async.py::test_leak[asyncio-dict_row-many-Format.BINARY-t] - AssertionError: objects leaked: -1, 0
FAILED tests/test_cursor_async.py::test_leak[asyncio-dict_row-one-Format.BINARY-t] - AssertionError: objects leaked: 1, -1
FAILED tests/test_client_cursor_async.py::test_leak[asyncio-dict_row-many] - AssertionError: objects leaked: -1, 0
FAILED tests/test_client_cursor_async.py::test_leak[asyncio-namedtuple_row-many] - AssertionError: objects leaked: -1, 1
FAILED tests/test_client_cursor_async.py::test_leak[asyncio-namedtuple_row-one] - AssertionError: objects leaked: -1, 0
FAILED tests/test_client_cursor_async.py::test_leak[asyncio-tuple_row-one] - AssertionError: objects leaked: -1, 0
FAILED tests/test_client_cursor_async.py::test_leak[asyncio-namedtuple_row-all] - AssertionError: objects leaked: 0, 1
FAILED tests/test_client_cursor_async.py::test_leak[asyncio-namedtuple_row-iter] - AssertionError: objects leaked: 0, -1
FAILED tests/test_client_cursor_async.py::test_leak[asyncio-tuple_row-all] - AssertionError: objects leaked: 0, 1
FAILED tests/test_client_cursor_async.py::test_leak[asyncio-tuple_row-iter] - AssertionError: objects leaked: -1, 0
FAILED tests/test_client_cursor_async.py::test_leak[asyncio-tuple_row-many] - AssertionError: objects leaked: -1, 0
FAILED tests/test_client_cursor_async.py::test_leak[asyncio-dict_row-iter] - AssertionError: objects leaked: 1, -1
= 76 failed, 4393 passed, 148 skipped, 78 deselected, 29 xfailed in 589.11s (0:09:49) =
```
