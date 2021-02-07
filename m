From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyotp: 2.5.1 -> 2.6.0
Date: Sun, 07 Feb 2021 17:19:27 +0000
Message-ID: <112283.c774712362@nixpkgs.nixlore.dev>
In-Reply-To: <112283@nixpkgs.nixlore.dev>
References: <112283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112283#issuecomment-774712362
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And in https://github.com/NixOS/nixpkgs/pull/112283#issuecomment-774653052 we have an <s>incomplete</s> collapsed log.
``` 
==================================== ERRORS ====================================
[31m[1m_________________ ERROR at setup of test_scan_match_st[pyloop] _________________[0m
[gw0] linux -- Python 3.8.7 /nix/store/akrgx3370c6bl8akpd3j75hzqclicdl4-python3-3.8.7/bin/python3.8

loop_factory = <class 'asyncio.unix_events._UnixDefaultEventLoopPolicy'>
fast = False, loop_debug = False

    [37m@pytest[39;49;00m.fixture
    [94mdef[39;49;00m [92mloop[39;49;00m(loop_factory, fast, loop_debug):  [90m# type: ignore[39;49;00m
        [33m"""Return an instance of the event loop."""[39;49;00m
        policy = loop_factory()
        asyncio.set_event_loop_policy(policy)
>       [94mwith[39;49;00m loop_context(fast=fast) [94mas[39;49;00m _loop:

[1m[31m/nix/store/ix0rsk9sx75vr3g3sk8rgh1bqb6psp8y-python3.8-aiohttp-3.7.3/lib/python3.8/site-packages/aiohttp/pytest_plugin.py[0m:228: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
[1m[31m/nix/store/akrgx3370c6bl8akpd3j75hzqclicdl4-python3-3.8.7/lib/python3.8/contextlib.py[0m:113: in __enter__
    [94mreturn[39;49;00m [96mnext[39;49;00m([96mself[39;49;00m.gen)
[1m[31m/nix/store/ix0rsk9sx75vr3g3sk8rgh1bqb6psp8y-python3.8-aiohttp-3.7.3/lib/python3.8/site-packages/aiohttp/test_utils.py[0m:493: in loop_context
    loop = setup_test_loop(loop_factory)
[1m[31m/nix/store/ix0rsk9sx75vr3g3sk8rgh1bqb6psp8y-python3.8-aiohttp-3.7.3/lib/python3.8/site-packages/aiohttp/test_utils.py[0m:514: in setup_test_loop
    asyncio.set_event_loop(loop)
[1m[31m/nix/store/akrgx3370c6bl8akpd3j75hzqclicdl4-python3-3.8.7/lib/python3.8/asyncio/events.py[0m:753: in set_event_loop
    get_event_loop_policy().set_event_loop(loop)
[1m[31m/nix/store/akrgx3370c6bl8akpd3j75hzqclicdl4-python3-3.8.7/lib/python3.8/asyncio/unix_events.py[0m:1369: in set_event_loop
    [96mself[39;49;00m._watcher.attach_loop(loop)
[1m[31m/nix/store/akrgx3370c6bl8akpd3j75hzqclicdl4-python3-3.8.7/lib/python3.8/asyncio/unix_events.py[0m:931: in attach_loop
    [96mself[39;49;00m._do_waitpid_all()
[1m[31m/nix/store/akrgx3370c6bl8akpd3j75hzqclicdl4-python3-3.8.7/lib/python3.8/asyncio/unix_events.py[0m:985: in _do_waitpid_all
    [96mself[39;49;00m._do_waitpid(pid)
[1m[31m/nix/store/akrgx3370c6bl8akpd3j75hzqclicdl4-python3-3.8.7/lib/python3.8/asyncio/unix_events.py[0m:1019: in _do_waitpid
    callback(pid, returncode, *args)
[1m[31m/nix/store/akrgx3370c6bl8akpd3j75hzqclicdl4-python3-3.8.7/lib/python3.8/asyncio/unix_events.py[0m:216: in _child_watcher_callback
    [96mself[39;49;00m.call_soon_threadsafe(transp._process_exited, returncode)
[1m[31m/nix/store/akrgx3370c6bl8akpd3j75hzqclicdl4-python3-3.8.7/lib/python3.8/asyncio/base_events.py[0m:764: in call_soon_threadsafe
    [96mself[39;49;00m._check_closed()
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <_UnixSelectorEventLoop running=False closed=True debug=False>

    [94mdef[39;49;00m [92m_check_closed[39;49;00m([96mself[39;49;00m):
        [94mif[39;49;00m [96mself[39;49;00m._closed:
>           [94mraise[39;49;00m [96mRuntimeError[39;49;00m([33m'[39;49;00m[33mEvent loop is closed[39;49;00m[33m'[39;49;00m)
[1m[31mE           RuntimeError: Event loop is closed[0m

[1m[31m/nix/store/akrgx3370c6bl8akpd3j75hzqclicdl4-python3-3.8.7/lib/python3.8/asyncio/base_events.py[0m:508: RuntimeError
------------------------------ Captured log setup ------------------------------
DEBUG    asyncio:selector_events.py:59 Using selector: EpollSelector
```
