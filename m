From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maigret: 0.4.3 -> 0.4.4
Date: Mon, 03 Oct 2022 18:14:33 +0000
Message-ID: <194216.c1265843470@nixpkgs.nixlore.dev>
In-Reply-To: <194216@nixpkgs.nixlore.dev>
References: <194216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194216#issuecomment-1265843470
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`tests/test_executors.py`, `test_asyncio_progressbar_executor` is failing on darwin (x86_64 and aarch64):
```
=================================== FAILURES ===================================
______________________ test_asyncio_progressbar_executor _______________________
    @pytest.mark.asyncio
    async def test_asyncio_progressbar_executor():
        tasks = [(func, [n], {}) for n in range(10)]
    
        executor = AsyncioProgressbarExecutor(logger=logger)
        # no guarantees for the results order
        assert sorted(await executor.run(tasks)) == [0, 1, 2, 3, 4, 5, 6, 7, 8, 9]
        assert executor.execution_time > 0.2
>       assert executor.execution_time < 0.3
E       assert 0.7072508335113525 < 0.3
E        +  where 0.7072508335113525 = <maigret.executors.AsyncioProgressbarExecutor object at 0x10fa2db70>.execution_time
tests/test_executors.py:37: AssertionError
```
I might need to dig deaper but this test seems to be dependant on time.
