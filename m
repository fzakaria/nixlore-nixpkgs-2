From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python updates 2023-07-18
Date: Wed, 19 Jul 2023 22:21:46 +0000
Message-ID: <244135.c1642840354@nixpkgs.nixlore.dev>
In-Reply-To: <244135@nixpkgs.nixlore.dev>
References: <244135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244135#issuecomment-1642840354
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python3.pkgs.aiohttp` fails to build for me
```
==================================== ERRORS ====================================
_ ERROR at teardown of test_static_file_if_match[sendfile-pyloop-Fri, 31 Dec 0000 23:59:59 GMT] _

cls = <class '_pytest.runner.CallInfo'>
func = <function call_runtest_hook.<locals>.<lambda> at 0x7ffff27ab910>
when = 'teardown'
reraise = (<class '_pytest.outcomes.Exit'>, <class 'KeyboardInterrupt'>)

    @classmethod
    def from_call(
        cls,
        func: "Callable[[], TResult]",
        when: "Literal['collect', 'setup', 'call', 'teardown']",
        reraise: Optional[
            Union[Type[BaseException], Tuple[Type[BaseException], ...]]
        ] = None,
    ) -> "CallInfo[TResult]":
        """Call func, wrapping the result in a CallInfo.

        :param func:
            The function to call. Called without arguments.
        :param when:
            The phase in which the function is called.
        :param reraise:
            Exception or exceptions that shall propagate if raised by the
            function, instead of being wrapped in the CallInfo.
        """
        excinfo = None
        start = timing.time()
        precise_start = timing.perf_counter()
        try:
>           result: Optional[TResult] = func()

cls        = <class '_pytest.runner.CallInfo'>
duration   = 0.08352013301919214
excinfo    = <ExceptionInfo PytestUnraisableExceptionWarning('Exception ignored in: <coroutine object RequestHandler._handle_reques...15, in _check_closed\n    raise RuntimeError(\'Event loop is closed\')\nRuntimeError: Event loop is closed\n') tblen=6>
func       = <function call_runtest_hook.<locals>.<lambda> at 0x7ffff27ab910>
precise_start = 158026.459581891
precise_stop = 158026.543102024
reraise    = (<class '_pytest.outcomes.Exit'>, <class 'KeyboardInterrupt'>)
result     = None
start      = 1689805080.4484549
stop       = 1689805080.5319767
when       = 'teardown'

/nix/store/rnjrmnbaiqmm4v575v6nz9jlq5r5f2ki-python3.10-pytest-7.2.1/lib/python3.10/site-packages/_pytest/runner.py:339:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
/nix/store/rnjrmnbaiqmm4v575v6nz9jlq5r5f2ki-python3.10-pytest-7.2.1/lib/python3.10/site-packages/_pytest/runner.py:260: in <lambda>
    lambda: ihook(item=item, **kwds), when=when, reraise=reraise
        ihook      = <_HookCaller 'pytest_runtest_teardown'>
        item       = <Function test_static_file_if_match[sendfile-pyloop-Fri, 31 Dec 0000 23:59:59 GMT]>
        kwds       = {'nextitem': <Function test_static_file_if_match[no_sendfile-pyloop-]>}
/nix/store/98n0v4v8r4hsnslgwj1p2dwr788lpd36-python3.10-pluggy-1.2.0/lib/python3.10/site-packages/pluggy/_hooks.py:433: in __call__
    return self._hookexec(self.name, self._hookimpls, kwargs, firstresult)
        firstresult = False
        kwargs     = {'item': <Function test_static_file_if_match[sendfile-pyloop-Fri, 31 Dec 0000 23:59:59 GMT]>, 'nextitem': <Function test_static_file_if_match[no_sendfile-pyloop-]>}
        self       = <_HookCaller 'pytest_runtest_teardown'>
/nix/store/98n0v4v8r4hsnslgwj1p2dwr788lpd36-python3.10-pluggy-1.2.0/lib/python3.10/site-packages/pluggy/_manager.py:112: in _hookexec
    return self._inner_hookexec(hook_name, methods, kwargs, firstresult)
        firstresult = False
        hook_name  = 'pytest_runtest_teardown'
        kwargs     = {'item': <Function test_static_file_if_match[sendfile-pyloop-Fri, 31 Dec 0000 23:59:59 GMT]>, 'nextitem': <Function test_static_file_if_match[no_sendfile-pyloop-]>}
        methods    = [<HookImpl plugin_name='runner', plugin=<module '_pytest.runner' from '/nix/store/rnjrmnbaiqmm4v575v6nz9jlq5r5f2ki-pyt...re/rnjrmnbaiqmm4v575v6nz9jlq5r5f2ki-python3.10-pytest-7.2.1/lib/python3.10/site-packages/_pytest/threadexception.py'>>]
        self       = <_pytest.config.PytestPluginManager object at 0x7ffff767faf0>
/nix/store/rnjrmnbaiqmm4v575v6nz9jlq5r5f2ki-python3.10-pytest-7.2.1/lib/python3.10/site-packages/_pytest/unraisableexception.py:93: in pytest_runtest_teardown
    yield from unraisable_exception_runtest_hook()
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

    def unraisable_exception_runtest_hook() -> Generator[None, None, None]:
        with catch_unraisable_exception() as cm:
            yield
            if cm.unraisable:
                if cm.unraisable.err_msg is not None:
                    err_msg = cm.unraisable.err_msg
                else:
                    err_msg = "Exception ignored in"
                msg = f"{err_msg}: {cm.unraisable.object!r}\n\n"
                msg += "".join(
                    traceback.format_exception(
                        cm.unraisable.exc_type,
                        cm.unraisable.exc_value,
                        cm.unraisable.exc_traceback,
                    )
                )
>               warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))
E               pytest.PytestUnraisableExceptionWarning: Exception ignored in: <coroutine object RequestHandler._handle_request at 0x7ffff2c7a180>
E
E               Traceback (most recent call last):
E                 File "/nix/store/3mlvhn0ygsv4qhhz9r3446dbz3fdkl1j-python3.10-aiohttp-3.8.4/lib/python3.10/site-packages/aiohttp/web_fileresponse.py", line 286, in prepare
E                   return await self._sendfile(request, fobj, offset, count)
E               GeneratorExit
E
E               During handling of the above exception, another exception occurred:
E
E               Traceback (most recent call last):
E                 File "/nix/store/3mlvhn0ygsv4qhhz9r3446dbz3fdkl1j-python3.10-aiohttp-3.8.4/lib/python3.10/site-packages/aiohttp/web_protocol.py", line 458, in _handle_request
E                   reset = await self.finish_response(request, resp, start_time)
E                 File "/nix/store/3mlvhn0ygsv4qhhz9r3446dbz3fdkl1j-python3.10-aiohttp-3.8.4/lib/python3.10/site-packages/aiohttp/web_protocol.py", line 611, in finish_response
E                   await prepare_meth(request)
E                 File "/nix/store/3mlvhn0ygsv4qhhz9r3446dbz3fdkl1j-python3.10-aiohttp-3.8.4/lib/python3.10/site-packages/aiohttp/web_fileresponse.py", line 288, in prepare
E                   await loop.run_in_executor(None, fobj.close)
E                 File "/nix/store/jhflvwr40xbb0xr6jx4311icp9cym1fp-python3-3.10.12/lib/python3.10/asyncio/base_events.py", line 808, in run_in_executor
E                   self._check_closed()
E                 File "/nix/store/jhflvwr40xbb0xr6jx4311icp9cym1fp-python3-3.10.12/lib/python3.10/asyncio/base_events.py", line 515, in _check_closed
E                   raise RuntimeError('Event loop is closed')
E               RuntimeError: Event loop is closed

cm         = <_pytest.unraisableexception.catch_unraisable_exception object at 0x7ffff4268a00>
err_msg    = 'Exception ignored in'
msg        = 'Exception ignored in: <coroutine object RequestHandler._handle_request at 0x7ffff2c7a180>\n\nTraceback (most recent c...y", line 515, in _check_closed\n    raise RuntimeError(\'Event loop is closed\')\nRuntimeError: Event loop is closed\n'

/nix/store/rnjrmnbaiqmm4v575v6nz9jlq5r5f2ki-python3.10-pytest-7.2.1/lib/python3.10/site-packages/_pytest/unraisableexception.py:78: PytestUnraisableExceptionWarning
---------------------------- Captured log teardown -----------------------------
ERROR    asyncio:base_events.py:1758 Task was destroyed but it is pending!
task: <Task pending name='Task-5389' coro=<RequestHandler._handle_request() running at /nix/store/3mlvhn0ygsv4qhhz9r3446dbz3fdkl1j-python3.10-aiohttp-3.8.4/lib/python3.10/site-packages/aiohttp/web_protocol.py:458> wait_for=<Future pending cb=[_chain_future.<locals>._call_check_cancel() at /nix/store/jhflvwr40xbb0xr6jx4311icp9cym1fp-python3-3.10.12/lib/python3.10/asyncio/futures.py:385, Task.task_wakeup()]> cb=[Task.task_wakeup()]>
ERROR    asyncio:base_events.py:1758 Task was destroyed but it is pending!
task: <Task pending name='Task-5387' coro=<RequestHandler.start() running at /nix/store/3mlvhn0ygsv4qhhz9r3446dbz3fdkl1j-python3.10-aiohttp-3.8.4/lib/python3.10/site-packages/aiohttp/web_protocol.py:512> wait_for=<Task pending name='Task-5389' coro=<RequestHandler._handle_request() done, defined at /nix/store/3mlvhn0ygsv4qhhz9r3446dbz3fdkl1j-python3.10-aiohttp-3.8.4/lib/python3.10/site-packages/aiohttp/web_protocol.py:423> wait_for=<Future pending cb=[_chain_future.<locals>._call_check_cancel() at /nix/store/jhflvwr40xbb0xr6jx4311icp9cym1fp-python3-3.10.12/lib/python3.10/asyncio/futures.py:385, Task.task_wakeup()]> cb=[Task.task_wakeup()]>>
ERROR    asyncio:base_events.py:1758 Task was destroyed but it is pending!
task: <Task pending name='Task-5402' coro=<RequestHandler._handle_request() running at /nix/store/3mlvhn0ygsv4qhhz9r3446dbz3fdkl1j-python3.10-aiohttp-3.8.4/lib/python3.10/site-packages/aiohttp/web_protocol.py:458> wait_for=<Future finished result=None> cb=[Task.task_wakeup()]>
ERROR    asyncio:base_events.py:1758 Task was destroyed but it is pending!
task: <Task pending name='Task-5400' coro=<RequestHandler.start() running at /nix/store/3mlvhn0ygsv4qhhz9r3446dbz3fdkl1j-python3.10-aiohttp-3.8.4/lib/python3.10/site-packages/aiohttp/web_protocol.py:512> wait_for=<Task pending name='Task-5402' coro=<RequestHandler._handle_request() done, defined at /nix/store/3mlvhn0ygsv4qhhz9r3446dbz3fdkl1j-python3.10-aiohttp-3.8.4/lib/python3.10/site-packages/aiohttp/web_protocol.py:423> wait_for=<Future finished result=None> cb=[Task.task_wakeup()]>>
_ ERROR at teardown of test_static_file_if_match_custom_tags[sendfile-pyloop-etags0-200-] _

cls = <class '_pytest.runner.CallInfo'>
func = <function call_runtest_hook.<locals>.<lambda> at 0x7ffff27abd90>
when = 'teardown'
reraise = (<class '_pytest.outcomes.Exit'>, <class 'KeyboardInterrupt'>)

    @classmethod
    def from_call(
        cls,
        func: "Callable[[], TResult]",
        when: "Literal['collect', 'setup', 'call', 'teardown']",
        reraise: Optional[
            Union[Type[BaseException], Tuple[Type[BaseException], ...]]
        ] = None,
    ) -> "CallInfo[TResult]":
        """Call func, wrapping the result in a CallInfo.

        :param func:
            The function to call. Called without arguments.
        :param when:
            The phase in which the function is called.
        :param reraise:
            Exception or exceptions that shall propagate if raised by the
            function, instead of being wrapped in the CallInfo.
        """
        excinfo = None
        start = timing.time()
        precise_start = timing.perf_counter()
        try:
>           result: Optional[TResult] = func()

cls        = <class '_pytest.runner.CallInfo'>
duration   = 0.0804709340154659
excinfo    = <ExceptionInfo PytestUnraisableExceptionWarning('Exception ignored in: <coroutine object RequestHandler._handle_reques...15, in _check_closed\n    raise RuntimeError(\'Event loop is closed\')\nRuntimeError: Event loop is closed\n') tblen=6>
func       = <function call_runtest_hook.<locals>.<lambda> at 0x7ffff27abd90>
precise_start = 158026.844872655
precise_stop = 158026.925343589
reraise    = (<class '_pytest.outcomes.Exit'>, <class 'KeyboardInterrupt'>)
result     = None
start      = 1689805080.8337455
stop       = 1689805080.9142187
when       = 'teardown'

/nix/store/rnjrmnbaiqmm4v575v6nz9jlq5r5f2ki-python3.10-pytest-7.2.1/lib/python3.10/site-packages/_pytest/runner.py:339:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
/nix/store/rnjrmnbaiqmm4v575v6nz9jlq5r5f2ki-python3.10-pytest-7.2.1/lib/python3.10/site-packages/_pytest/runner.py:260: in <lambda>
    lambda: ihook(item=item, **kwds), when=when, reraise=reraise
        ihook      = <_HookCaller 'pytest_runtest_teardown'>
        item       = <Function test_static_file_if_match_custom_tags[sendfile-pyloop-etags0-200-]>
        kwds       = {'nextitem': <Function test_static_file_if_match_custom_tags[sendfile-pyloop-etags0-200-Fri, 31 Dec 0000 23:59:59 GMT]>}
/nix/store/98n0v4v8r4hsnslgwj1p2dwr788lpd36-python3.10-pluggy-1.2.0/lib/python3.10/site-packages/pluggy/_hooks.py:433: in __call__
    return self._hookexec(self.name, self._hookimpls, kwargs, firstresult)
        firstresult = False
        kwargs     = {'item': <Function test_static_file_if_match_custom_tags[sendfile-pyloop-etags0-200-]>, 'nextitem': <Function test_static_file_if_match_custom_tags[sendfile-pyloop-etags0-200-Fri, 31 Dec 0000 23:59:59 GMT]>}
        self       = <_HookCaller 'pytest_runtest_teardown'>
/nix/store/98n0v4v8r4hsnslgwj1p2dwr788lpd36-python3.10-pluggy-1.2.0/lib/python3.10/site-packages/pluggy/_manager.py:112: in _hookexec
    return self._inner_hookexec(hook_name, methods, kwargs, firstresult)
        firstresult = False
        hook_name  = 'pytest_runtest_teardown'
        kwargs     = {'item': <Function test_static_file_if_match_custom_tags[sendfile-pyloop-etags0-200-]>, 'nextitem': <Function test_static_file_if_match_custom_tags[sendfile-pyloop-etags0-200-Fri, 31 Dec 0000 23:59:59 GMT]>}
        methods    = [<HookImpl plugin_name='runner', plugin=<module '_pytest.runner' from '/nix/store/rnjrmnbaiqmm4v575v6nz9jlq5r5f2ki-pyt...re/rnjrmnbaiqmm4v575v6nz9jlq5r5f2ki-python3.10-pytest-7.2.1/lib/python3.10/site-packages/_pytest/threadexception.py'>>]
        self       = <_pytest.config.PytestPluginManager object at 0x7ffff767faf0>
/nix/store/rnjrmnbaiqmm4v575v6nz9jlq5r5f2ki-python3.10-pytest-7.2.1/lib/python3.10/site-packages/_pytest/unraisableexception.py:93: in pytest_runtest_teardown
    yield from unraisable_exception_runtest_hook()
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

    def unraisable_exception_runtest_hook() -> Generator[None, None, None]:
        with catch_unraisable_exception() as cm:
            yield
            if cm.unraisable:
                if cm.unraisable.err_msg is not None:
                    err_msg = cm.unraisable.err_msg
                else:
                    err_msg = "Exception ignored in"
                msg = f"{err_msg}: {cm.unraisable.object!r}\n\n"
                msg += "".join(
                    traceback.format_exception(
                        cm.unraisable.exc_type,
                        cm.unraisable.exc_value,
                        cm.unraisable.exc_traceback,
                    )
                )
>               warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))
E               pytest.PytestUnraisableExceptionWarning: Exception ignored in: <coroutine object RequestHandler._handle_request at 0x7ffff2ce1460>
E
E               Traceback (most recent call last):
E                 File "/nix/store/3mlvhn0ygsv4qhhz9r3446dbz3fdkl1j-python3.10-aiohttp-3.8.4/lib/python3.10/site-packages/aiohttp/web_fileresponse.py", line 286, in prepare
E                   return await self._sendfile(request, fobj, offset, count)
E               GeneratorExit
E
E               During handling of the above exception, another exception occurred:
E
E               Traceback (most recent call last):
E                 File "/nix/store/3mlvhn0ygsv4qhhz9r3446dbz3fdkl1j-python3.10-aiohttp-3.8.4/lib/python3.10/site-packages/aiohttp/web_protocol.py", line 458, in _handle_request
E                   reset = await self.finish_response(request, resp, start_time)
E                 File "/nix/store/3mlvhn0ygsv4qhhz9r3446dbz3fdkl1j-python3.10-aiohttp-3.8.4/lib/python3.10/site-packages/aiohttp/web_protocol.py", line 611, in finish_response
E                   await prepare_meth(request)
E                 File "/nix/store/3mlvhn0ygsv4qhhz9r3446dbz3fdkl1j-python3.10-aiohttp-3.8.4/lib/python3.10/site-packages/aiohttp/web_fileresponse.py", line 288, in prepare
E                   await loop.run_in_executor(None, fobj.close)
E                 File "/nix/store/jhflvwr40xbb0xr6jx4311icp9cym1fp-python3-3.10.12/lib/python3.10/asyncio/base_events.py", line 808, in run_in_executor
E                   self._check_closed()
E                 File "/nix/store/jhflvwr40xbb0xr6jx4311icp9cym1fp-python3-3.10.12/lib/python3.10/asyncio/base_events.py", line 515, in _check_closed
E                   raise RuntimeError('Event loop is closed')
E               RuntimeError: Event loop is closed

cm         = <_pytest.unraisableexception.catch_unraisable_exception object at 0x7ffff41be080>
err_msg    = 'Exception ignored in'
msg        = 'Exception ignored in: <coroutine object RequestHandler._handle_request at 0x7ffff2ce1460>\n\nTraceback (most recent c...y", line 515, in _check_closed\n    raise RuntimeError(\'Event loop is closed\')\nRuntimeError: Event loop is closed\n'

/nix/store/rnjrmnbaiqmm4v575v6nz9jlq5r5f2ki-python3.10-pytest-7.2.1/lib/python3.10/site-packages/_pytest/unraisableexception.py:78: PytestUnraisableExceptionWarning
---------------------------- Captured log teardown -----------------------------
ERROR    asyncio:base_events.py:1758 Task was destroyed but it is pending!
task: <Task pending name='Task-5428' coro=<RequestHandler._handle_request() running at /nix/store/3mlvhn0ygsv4qhhz9r3446dbz3fdkl1j-python3.10-aiohttp-3.8.4/lib/python3.10/site-packages/aiohttp/web_protocol.py:458> wait_for=<Future pending cb=[_chain_future.<locals>._call_check_cancel() at /nix/store/jhflvwr40xbb0xr6jx4311icp9cym1fp-python3-3.10.12/lib/python3.10/asyncio/futures.py:385, Task.task_wakeup()]> cb=[Task.task_wakeup()]>
ERROR    asyncio:base_events.py:1758 Task was destroyed but it is pending!
task: <Task pending name='Task-5426' coro=<RequestHandler.start() running at /nix/store/3mlvhn0ygsv4qhhz9r3446dbz3fdkl1j-python3.10-aiohttp-3.8.4/lib/python3.10/site-packages/aiohttp/web_protocol.py:512> wait_for=<Task pending name='Task-5428' coro=<RequestHandler._handle_request() done, defined at /nix/store/3mlvhn0ygsv4qhhz9r3446dbz3fdkl1j-python3.10-aiohttp-3.8.4/lib/python3.10/site-packages/aiohttp/web_protocol.py:423> wait_for=<Future pending cb=[_chain_future.<locals>._call_check_cancel() at /nix/store/jhflvwr40xbb0xr6jx4311icp9cym1fp-python3-3.10.12/lib/python3.10/asyncio/futures.py:385, Task.task_wakeup()]> cb=[Task.task_wakeup()]>>
_ ERROR at teardown of test_static_file_if_none_match[no_sendfile-pyloop-additional_etags0-] _

cls = <class '_pytest.runner.CallInfo'>
func = <function call_runtest_hook.<locals>.<lambda> at 0x7ffff27ab910>
when = 'teardown'
reraise = (<class '_pytest.outcomes.Exit'>, <class 'KeyboardInterrupt'>)

    @classmethod
    def from_call(
        cls,
        func: "Callable[[], TResult]",
        when: "Literal['collect', 'setup', 'call', 'teardown']",
        reraise: Optional[
            Union[Type[BaseException], Tuple[Type[BaseException], ...]]
        ] = None,
    ) -> "CallInfo[TResult]":
        """Call func, wrapping the result in a CallInfo.

        :param func:
            The function to call. Called without arguments.
        :param when:
            The phase in which the function is called.
        :param reraise:
            Exception or exceptions that shall propagate if raised by the
            function, instead of being wrapped in the CallInfo.
        """
        excinfo = None
        start = timing.time()
        precise_start = timing.perf_counter()
        try:
>           result: Optional[TResult] = func()

cls        = <class '_pytest.runner.CallInfo'>
duration   = 0.09166061799624003
excinfo    = <ExceptionInfo PytestUnraisableExceptionWarning('Exception ignored in: <coroutine object RequestHandler._handle_reques...15, in _check_closed\n    raise RuntimeError(\'Event loop is closed\')\nRuntimeError: Event loop is closed\n') tblen=6>
func       = <function call_runtest_hook.<locals>.<lambda> at 0x7ffff27ab910>
precise_start = 158028.223420928
precise_stop = 158028.315081546
reraise    = (<class '_pytest.outcomes.Exit'>, <class 'KeyboardInterrupt'>)
result     = None
start      = 1689805082.212294
stop       = 1689805082.3039565
when       = 'teardown'

/nix/store/rnjrmnbaiqmm4v575v6nz9jlq5r5f2ki-python3.10-pytest-7.2.1/lib/python3.10/site-packages/_pytest/runner.py:339:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
/nix/store/rnjrmnbaiqmm4v575v6nz9jlq5r5f2ki-python3.10-pytest-7.2.1/lib/python3.10/site-packages/_pytest/runner.py:260: in <lambda>
    lambda: ihook(item=item, **kwds), when=when, reraise=reraise
        ihook      = <_HookCaller 'pytest_runtest_teardown'>
        item       = <Function test_static_file_if_none_match[no_sendfile-pyloop-additional_etags0-]>
        kwds       = {'nextitem': <Function test_static_file_if_none_match[no_sendfile-pyloop-additional_etags0-Fri, 31 Dec 9999 23:59:59 GMT]>}
/nix/store/98n0v4v8r4hsnslgwj1p2dwr788lpd36-python3.10-pluggy-1.2.0/lib/python3.10/site-packages/pluggy/_hooks.py:433: in __call__
    return self._hookexec(self.name, self._hookimpls, kwargs, firstresult)
        firstresult = False
        kwargs     = {'item': <Function test_static_file_if_none_match[no_sendfile-pyloop-additional_etags0-]>, 'nextitem': <Function test_static_file_if_none_match[no_sendfile-pyloop-additional_etags0-Fri, 31 Dec 9999 23:59:59 GMT]>}
        self       = <_HookCaller 'pytest_runtest_teardown'>
/nix/store/98n0v4v8r4hsnslgwj1p2dwr788lpd36-python3.10-pluggy-1.2.0/lib/python3.10/site-packages/pluggy/_manager.py:112: in _hookexec
    return self._inner_hookexec(hook_name, methods, kwargs, firstresult)
        firstresult = False
        hook_name  = 'pytest_runtest_teardown'
        kwargs     = {'item': <Function test_static_file_if_none_match[no_sendfile-pyloop-additional_etags0-]>, 'nextitem': <Function test_static_file_if_none_match[no_sendfile-pyloop-additional_etags0-Fri, 31 Dec 9999 23:59:59 GMT]>}
        methods    = [<HookImpl plugin_name='runner', plugin=<module '_pytest.runner' from '/nix/store/rnjrmnbaiqmm4v575v6nz9jlq5r5f2ki-pyt...re/rnjrmnbaiqmm4v575v6nz9jlq5r5f2ki-python3.10-pytest-7.2.1/lib/python3.10/site-packages/_pytest/threadexception.py'>>]
        self       = <_pytest.config.PytestPluginManager object at 0x7ffff767faf0>
/nix/store/rnjrmnbaiqmm4v575v6nz9jlq5r5f2ki-python3.10-pytest-7.2.1/lib/python3.10/site-packages/_pytest/unraisableexception.py:93: in pytest_runtest_teardown
    yield from unraisable_exception_runtest_hook()
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

    def unraisable_exception_runtest_hook() -> Generator[None, None, None]:
        with catch_unraisable_exception() as cm:
            yield
            if cm.unraisable:
                if cm.unraisable.err_msg is not None:
                    err_msg = cm.unraisable.err_msg
                else:
                    err_msg = "Exception ignored in"
                msg = f"{err_msg}: {cm.unraisable.object!r}\n\n"
                msg += "".join(
                    traceback.format_exception(
                        cm.unraisable.exc_type,
                        cm.unraisable.exc_value,
                        cm.unraisable.exc_traceback,
                    )
                )
>               warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))
E               pytest.PytestUnraisableExceptionWarning: Exception ignored in: <coroutine object RequestHandler._handle_request at 0x7ffff2ce1230>
E
E               Traceback (most recent call last):
E                 File "/nix/store/3mlvhn0ygsv4qhhz9r3446dbz3fdkl1j-python3.10-aiohttp-3.8.4/lib/python3.10/site-packages/aiohttp/web_fileresponse.py", line 286, in prepare
E                   return await self._sendfile(request, fobj, offset, count)
E               GeneratorExit
E
E               During handling of the above exception, another exception occurred:
E
E               Traceback (most recent call last):
E                 File "/nix/store/3mlvhn0ygsv4qhhz9r3446dbz3fdkl1j-python3.10-aiohttp-3.8.4/lib/python3.10/site-packages/aiohttp/web_protocol.py", line 458, in _handle_request
E                   reset = await self.finish_response(request, resp, start_time)
E                 File "/nix/store/3mlvhn0ygsv4qhhz9r3446dbz3fdkl1j-python3.10-aiohttp-3.8.4/lib/python3.10/site-packages/aiohttp/web_protocol.py", line 611, in finish_response
E                   await prepare_meth(request)
E                 File "/nix/store/3mlvhn0ygsv4qhhz9r3446dbz3fdkl1j-python3.10-aiohttp-3.8.4/lib/python3.10/site-packages/aiohttp/web_fileresponse.py", line 288, in prepare
E                   await loop.run_in_executor(None, fobj.close)
E                 File "/nix/store/jhflvwr40xbb0xr6jx4311icp9cym1fp-python3-3.10.12/lib/python3.10/asyncio/base_events.py", line 808, in run_in_executor
E                   self._check_closed()
E                 File "/nix/store/jhflvwr40xbb0xr6jx4311icp9cym1fp-python3-3.10.12/lib/python3.10/asyncio/base_events.py", line 515, in _check_closed
E                   raise RuntimeError('Event loop is closed')
E               RuntimeError: Event loop is closed

cm         = <_pytest.unraisableexception.catch_unraisable_exception object at 0x7ffff4bd6e00>
err_msg    = 'Exception ignored in'
msg        = 'Exception ignored in: <coroutine object RequestHandler._handle_request at 0x7ffff2ce1230>\n\nTraceback (most recent c...y", line 515, in _check_closed\n    raise RuntimeError(\'Event loop is closed\')\nRuntimeError: Event loop is closed\n'

/nix/store/rnjrmnbaiqmm4v575v6nz9jlq5r5f2ki-python3.10-pytest-7.2.1/lib/python3.10/site-packages/_pytest/unraisableexception.py:78: PytestUnraisableExceptionWarning
---------------------------- Captured log teardown -----------------------------
ERROR    asyncio:base_events.py:1758 Task was destroyed but it is pending!
task: <Task pending name='Task-5544' coro=<RequestHandler._handle_request() running at /nix/store/3mlvhn0ygsv4qhhz9r3446dbz3fdkl1j-python3.10-aiohttp-3.8.4/lib/python3.10/site-packages/aiohttp/web_protocol.py:458> wait_for=<Future pending cb=[_chain_future.<locals>._call_check_cancel() at /nix/store/jhflvwr40xbb0xr6jx4311icp9cym1fp-python3-3.10.12/lib/python3.10/asyncio/futures.py:385, Task.task_wakeup()]> cb=[Task.task_wakeup()]>
ERROR    asyncio:base_events.py:1758 Task was destroyed but it is pending!
task: <Task pending name='Task-5542' coro=<RequestHandler.start() running at /nix/store/3mlvhn0ygsv4qhhz9r3446dbz3fdkl1j-python3.10-aiohttp-3.8.4/lib/python3.10/site-packages/aiohttp/web_protocol.py:512> wait_for=<Task pending name='Task-5544' coro=<RequestHandler._handle_request() done, defined at /nix/store/3mlvhn0ygsv4qhhz9r3446dbz3fdkl1j-python3.10-aiohttp-3.8.4/lib/python3.10/site-packages/aiohttp/web_protocol.py:423> wait_for=<Future pending cb=[_chain_future.<locals>._call_check_cancel() at /nix/store/jhflvwr40xbb0xr6jx4311icp9cym1fp-python3-3.10.12/lib/python3.10/asyncio/futures.py:385, Task.task_wakeup()]> cb=[Task.task_wakeup()]>>
__ ERROR at teardown of test_static_file_if_none_match_star[sendfile-pyloop] ___

cls = <class '_pytest.runner.CallInfo'>
func = <function call_runtest_hook.<locals>.<lambda> at 0x7ffff27abe20>
when = 'teardown'
reraise = (<class '_pytest.outcomes.Exit'>, <class 'KeyboardInterrupt'>)

    @classmethod
    def from_call(
        cls,
        func: "Callable[[], TResult]",
        when: "Literal['collect', 'setup', 'call', 'teardown']",
        reraise: Optional[
            Union[Type[BaseException], Tuple[Type[BaseException], ...]]
        ] = None,
    ) -> "CallInfo[TResult]":
        """Call func, wrapping the result in a CallInfo.

        :param func:
            The function to call. Called without arguments.
        :param when:
            The phase in which the function is called.
        :param reraise:
            Exception or exceptions that shall propagate if raised by the
            function, instead of being wrapped in the CallInfo.
        """
        excinfo = None
        start = timing.time()
        precise_start = timing.perf_counter()
        try:
>           result: Optional[TResult] = func()

cls        = <class '_pytest.runner.CallInfo'>
duration   = 0.10430815399740823
excinfo    = <ExceptionInfo PytestUnraisableExceptionWarning('Exception ignored in: <coroutine object RequestHandler._handle_reques...15, in _check_closed\n    raise RuntimeError(\'Event loop is closed\')\nRuntimeError: Event loop is closed\n') tblen=6>
func       = <function call_runtest_hook.<locals>.<lambda> at 0x7ffff27abe20>
precise_start = 158028.824596503
precise_stop = 158028.928904657
reraise    = (<class '_pytest.outcomes.Exit'>, <class 'KeyboardInterrupt'>)
result     = None
start      = 1689805082.8134692
stop       = 1689805082.91778
when       = 'teardown'

/nix/store/rnjrmnbaiqmm4v575v6nz9jlq5r5f2ki-python3.10-pytest-7.2.1/lib/python3.10/site-packages/_pytest/runner.py:339:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
/nix/store/rnjrmnbaiqmm4v575v6nz9jlq5r5f2ki-python3.10-pytest-7.2.1/lib/python3.10/site-packages/_pytest/runner.py:260: in <lambda>
    lambda: ihook(item=item, **kwds), when=when, reraise=reraise
        ihook      = <_HookCaller 'pytest_runtest_teardown'>
        item       = <Function test_static_file_if_none_match_star[sendfile-pyloop]>
        kwds       = {'nextitem': <Function test_static_file_if_none_match_star[no_sendfile-pyloop]>}
/nix/store/98n0v4v8r4hsnslgwj1p2dwr788lpd36-python3.10-pluggy-1.2.0/lib/python3.10/site-packages/pluggy/_hooks.py:433: in __call__
    return self._hookexec(self.name, self._hookimpls, kwargs, firstresult)
        firstresult = False
        kwargs     = {'item': <Function test_static_file_if_none_match_star[sendfile-pyloop]>, 'nextitem': <Function test_static_file_if_none_match_star[no_sendfile-pyloop]>}
        self       = <_HookCaller 'pytest_runtest_teardown'>
/nix/store/98n0v4v8r4hsnslgwj1p2dwr788lpd36-python3.10-pluggy-1.2.0/lib/python3.10/site-packages/pluggy/_manager.py:112: in _hookexec
    return self._inner_hookexec(hook_name, methods, kwargs, firstresult)
        firstresult = False
        hook_name  = 'pytest_runtest_teardown'
        kwargs     = {'item': <Function test_static_file_if_none_match_star[sendfile-pyloop]>, 'nextitem': <Function test_static_file_if_none_match_star[no_sendfile-pyloop]>}
        methods    = [<HookImpl plugin_name='runner', plugin=<module '_pytest.runner' from '/nix/store/rnjrmnbaiqmm4v575v6nz9jlq5r5f2ki-pyt...re/rnjrmnbaiqmm4v575v6nz9jlq5r5f2ki-python3.10-pytest-7.2.1/lib/python3.10/site-packages/_pytest/threadexception.py'>>]
        self       = <_pytest.config.PytestPluginManager object at 0x7ffff767faf0>
/nix/store/rnjrmnbaiqmm4v575v6nz9jlq5r5f2ki-python3.10-pytest-7.2.1/lib/python3.10/site-packages/_pytest/unraisableexception.py:93: in pytest_runtest_teardown
    yield from unraisable_exception_runtest_hook()
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

    def unraisable_exception_runtest_hook() -> Generator[None, None, None]:
        with catch_unraisable_exception() as cm:
            yield
            if cm.unraisable:
                if cm.unraisable.err_msg is not None:
                    err_msg = cm.unraisable.err_msg
                else:
                    err_msg = "Exception ignored in"
                msg = f"{err_msg}: {cm.unraisable.object!r}\n\n"
                msg += "".join(
                    traceback.format_exception(
                        cm.unraisable.exc_type,
                        cm.unraisable.exc_value,
                        cm.unraisable.exc_traceback,
                    )
                )
>               warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))
E               pytest.PytestUnraisableExceptionWarning: Exception ignored in: <coroutine object RequestHandler._handle_request at 0x7ffff2ce3840>
E
E               Traceback (most recent call last):
E                 File "/nix/store/3mlvhn0ygsv4qhhz9r3446dbz3fdkl1j-python3.10-aiohttp-3.8.4/lib/python3.10/site-packages/aiohttp/web_fileresponse.py", line 286, in prepare
E                   return await self._sendfile(request, fobj, offset, count)
E               GeneratorExit
E
E               During handling of the above exception, another exception occurred:
E
E               Traceback (most recent call last):
E                 File "/nix/store/3mlvhn0ygsv4qhhz9r3446dbz3fdkl1j-python3.10-aiohttp-3.8.4/lib/python3.10/site-packages/aiohttp/web_protocol.py", line 458, in _handle_request
E                   reset = await self.finish_response(request, resp, start_time)
E                 File "/nix/store/3mlvhn0ygsv4qhhz9r3446dbz3fdkl1j-python3.10-aiohttp-3.8.4/lib/python3.10/site-packages/aiohttp/web_protocol.py", line 611, in finish_response
E                   await prepare_meth(request)
E                 File "/nix/store/3mlvhn0ygsv4qhhz9r3446dbz3fdkl1j-python3.10-aiohttp-3.8.4/lib/python3.10/site-packages/aiohttp/web_fileresponse.py", line 288, in prepare
E                   await loop.run_in_executor(None, fobj.close)
E                 File "/nix/store/jhflvwr40xbb0xr6jx4311icp9cym1fp-python3-3.10.12/lib/python3.10/asyncio/base_events.py", line 808, in run_in_executor
E                   self._check_closed()
E                 File "/nix/store/jhflvwr40xbb0xr6jx4311icp9cym1fp-python3-3.10.12/lib/python3.10/asyncio/base_events.py", line 515, in _check_closed
E                   raise RuntimeError('Event loop is closed')
E               RuntimeError: Event loop is closed

cm         = <_pytest.unraisableexception.catch_unraisable_exception object at 0x7ffff4b26530>
err_msg    = 'Exception ignored in'
msg        = 'Exception ignored in: <coroutine object RequestHandler._handle_request at 0x7ffff2ce3840>\n\nTraceback (most recent c...y", line 515, in _check_closed\n    raise RuntimeError(\'Event loop is closed\')\nRuntimeError: Event loop is closed\n'

/nix/store/rnjrmnbaiqmm4v575v6nz9jlq5r5f2ki-python3.10-pytest-7.2.1/lib/python3.10/site-packages/_pytest/unraisableexception.py:78: PytestUnraisableExceptionWarning
---------------------------- Captured log teardown -----------------------------
ERROR    asyncio:base_events.py:1758 Task was destroyed but it is pending!
task: <Task pending name='Task-5596' coro=<RequestHandler._handle_request() running at /nix/store/3mlvhn0ygsv4qhhz9r3446dbz3fdkl1j-python3.10-aiohttp-3.8.4/lib/python3.10/site-packages/aiohttp/web_protocol.py:458> wait_for=<Future pending cb=[_chain_future.<locals>._call_check_cancel() at /nix/store/jhflvwr40xbb0xr6jx4311icp9cym1fp-python3-3.10.12/lib/python3.10/asyncio/futures.py:385, Task.task_wakeup()]> cb=[Task.task_wakeup()]>
ERROR    asyncio:base_events.py:1758 Task was destroyed but it is pending!
task: <Task pending name='Task-5594' coro=<RequestHandler.start() running at /nix/store/3mlvhn0ygsv4qhhz9r3446dbz3fdkl1j-python3.10-aiohttp-3.8.4/lib/python3.10/site-packages/aiohttp/web_protocol.py:512> wait_for=<Task pending name='Task-5596' coro=<RequestHandler._handle_request() done, defined at /nix/store/3mlvhn0ygsv4qhhz9r3446dbz3fdkl1j-python3.10-aiohttp-3.8.4/lib/python3.10/site-packages/aiohttp/web_protocol.py:423> wait_for=<Future pending cb=[_chain_future.<locals>._call_check_cancel() at /nix/store/jhflvwr40xbb0xr6jx4311icp9cym1fp-python3-3.10.12/lib/python3.10/asyncio/futures.py:385, Task.task_wakeup()]> cb=[Task.task_wakeup()]>>
```
