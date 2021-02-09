From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant: 2021.2.1 -> 2021.2.2
Date: Tue, 09 Feb 2021 02:01:19 +0000
Message-ID: <112446.c775598203@nixpkgs.nixlore.dev>
In-Reply-To: <112446@nixpkgs.nixlore.dev>
References: <112446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112446#issuecomment-775598203
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64 has a failing test in aiohttp, x86_64-linux fails somewhere in the vm test env.
```
=================================== FAILURES ===================================
_____________________________ test_throttle_async ______________________________
[gw30] linux -- Python 3.8.7 /nix/store/akrgx3370c6bl8akpd3j75hzqclicdl4-python3-3.8.7/bin/python3.8
pyfuncitem = <Function test_throttle_async>
    def pytest_pyfunc_call(pyfuncitem):  # type: ignore
        """
        Run coroutines in an event loop instead of a normal function call.
        """
        fast = pyfuncitem.config.getoption("--aiohttp-fast")
        if asyncio.iscoroutinefunction(pyfuncitem.function):
            existing_loop = pyfuncitem.funcargs.get(
                "proactor_loop"
            ) or pyfuncitem.funcargs.get("loop", None)
            with _runtime_warning_context():
                with _passthrough_loop_context(existing_loop, fast=fast) as _loop:
                    testargs = {
                        arg: pyfuncitem.funcargs[arg]
                        for arg in pyfuncitem._fixtureinfo.argnames
                    }
>                   _loop.run_until_complete(pyfuncitem.obj(**testargs))
/nix/store/ix0rsk9sx75vr3g3sk8rgh1bqb6psp8y-python3.8-aiohttp-3.7.3/lib/python3.8/site-packages/aiohttp/pytest_plugin.py:184: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
/nix/store/akrgx3370c6bl8akpd3j75hzqclicdl4-python3-3.8.7/lib/python3.8/contextlib.py:120: in __exit__
    next(self.gen)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
    @contextlib.contextmanager
    def _runtime_warning_context():  # type: ignore
        """
        Context manager which checks for RuntimeWarnings, specifically to
        avoid "coroutine 'X' was never awaited" warnings being missed.
    
        If RuntimeWarnings occur in the context a RuntimeError is raised.
        """
        with warnings.catch_warnings(record=True) as _warnings:
            yield
            rw = [
                "{w.filename}:{w.lineno}:{w.message}".format(w=w)
                for w in _warnings
                if w.category == RuntimeWarning
            ]
            if rw:
>               raise RuntimeError(
                    "{} Runtime Warning{},\n{}".format(
                        len(rw), "" if len(rw) == 1 else "s", "\n".join(rw)
                    )
                )
E               RuntimeError: 1 Runtime Warning,
E               /nix/store/ix0rsk9sx75vr3g3sk8rgh1bqb6psp8y-python3.8-aiohttp-3.7.3/lib/python3.8/site-packages/aiohttp/test_utils.py:536:coroutine 'Debouncer._handle_timer_finish' was never awaited
/nix/store/ix0rsk9sx75vr3g3sk8rgh1bqb6psp8y-python3.8-aiohttp-3.7.3/lib/python3.8/site-packages/aiohttp/pytest_plugin.py:138: RuntimeError
```
