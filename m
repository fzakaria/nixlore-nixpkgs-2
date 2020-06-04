From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.pytest-rerunfailures doesn't build due to failed tests
Date: Thu, 04 Jun 2020 22:11:07 +0000
Message-ID: <89508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89508
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Build fails due to failed tests:
```
running install tests
============================= test session starts ==============================
platform linux -- Python 3.7.7, pytest-5.4.2, py-1.8.1, pluggy-0.13.1
rootdir: /build/pytest-rerunfailures-8.0
plugins: rerunfailures-8.0
collected 37 items                                                             

test_pytest_rerunfailures.py ..............................FFFF...       [100%]

=================================== FAILURES ===================================
_______________ test_rerun_on_setup_class_with_error_with_reruns _______________

testdir = <Testdir local('/build/pytest-of-nixbld/pytest-0/test_rerun_on_setup_class_with_error_with_reruns0')>

    def test_rerun_on_setup_class_with_error_with_reruns(testdir):
        """
         Case: setup_class throwing error on the first execution for parametrized test
        """
        testdir.makepyfile("""
            import pytest

            pass_fixture = False

            class TestFoo(object):
                @classmethod
                def setup_class(cls):
                    global pass_fixture
                    if not pass_fixture:
                        pass_fixture = True
                        assert False
                    assert True
                @pytest.mark.parametrize('param', [1, 2, 3])
                def test_pass(self, param):
                    assert param""")
        result = testdir.runpytest('--reruns', '1')
>       assert_outcomes(result, passed=3, rerun=1)

/build/pytest-rerunfailures-8.0/test_pytest_rerunfailures.py:294:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
/build/pytest-rerunfailures-8.0/test_pytest_rerunfailures.py:27: in assert_outcomes
    outcomes = result.parseoutcomes()
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = <RunResult ret=ExitCode.INTERNAL_ERROR len(stdout.lines)=59 len(stderr.lines)=82 duration=0.05s>

    def parseoutcomes(self) -> Dict[str, int]:
        """Return a dictionary of outcomestring->num from parsing the terminal
        output that the test process produced.

        """
        for line in reversed(self.outlines):
            if rex_session_duration.search(line):
                outcomes = rex_outcome.findall(line)
                ret = {noun: int(count) for (count, noun) in outcomes}
                break
        else:
>           raise ValueError("Pytest terminal summary report not found")
E           ValueError: Pytest terminal summary report not found

/nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/pytester.py:446: ValueError
----------------------------- Captured stdout call -----------------------------
============================= test session starts ==============================
platform linux -- Python 3.7.7, pytest-5.4.2, py-1.8.1, pluggy-0.13.1
rootdir: /build/pytest-of-nixbld/pytest-0/test_rerun_on_setup_class_with_error_with_reruns0
plugins: rerunfailures-8.0
collected 3 items

test_rerun_on_setup_class_with_error_with_reruns.py R
INTERNALERROR> Traceback (most recent call last):
INTERNALERROR>   File "/nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/main.py", line 191, in wrap_session
INTERNALERROR>     session.exitstatus = doit(config, session) or 0
INTERNALERROR>   File "/nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/main.py", line 247, in _main
INTERNALERROR>     config.hook.pytest_runtestloop(session=session)
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/hooks.py", line 286, in __call__
INTERNALERROR>     return self._hookexec(self, self.get_hookimpls(), kwargs)
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 93, in _hookexec
INTERNALERROR>     return self._inner_hookexec(hook, methods, kwargs)
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 337, in traced_hookexec
INTERNALERROR>     return outcome.get_result()
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 80, in get_result
INTERNALERROR>     raise ex[1].with_traceback(ex[2])
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 52, in from_call
INTERNALERROR>     result = func()
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 335, in <lambda>
INTERNALERROR>     outcome = _Result.from_call(lambda: oldcall(hook, hook_impls, kwargs))
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 87, in <lambda>
INTERNALERROR>     firstresult=hook.spec.opts.get("firstresult") if hook.spec else False,
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 208, in _multicall
INTERNALERROR>     return outcome.get_result()
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 80, in get_result
INTERNALERROR>     raise ex[1].with_traceback(ex[2])
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 187, in _multicall
INTERNALERROR>     res = hook_impl.function(*args)
INTERNALERROR>   File "/nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/main.py", line 272, in pytest_runtestloop
INTERNALERROR>     item.config.hook.pytest_runtest_protocol(item=item, nextitem=nextitem)
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/hooks.py", line 286, in __call__
INTERNALERROR>     return self._hookexec(self, self.get_hookimpls(), kwargs)
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 93, in _hookexec
INTERNALERROR>     return self._inner_hookexec(hook, methods, kwargs)
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 337, in traced_hookexec
INTERNALERROR>     return outcome.get_result()
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 80, in get_result
INTERNALERROR>     raise ex[1].with_traceback(ex[2])
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 52, in from_call
INTERNALERROR>     result = func()
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 335, in <lambda>
INTERNALERROR>     outcome = _Result.from_call(lambda: oldcall(hook, hook_impls, kwargs))
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 87, in <lambda>
INTERNALERROR>     firstresult=hook.spec.opts.get("firstresult") if hook.spec else False,
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 208, in _multicall
INTERNALERROR>     return outcome.get_result()
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 80, in get_result
INTERNALERROR>     raise ex[1].with_traceback(ex[2])
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 187, in _multicall
INTERNALERROR>     res = hook_impl.function(*args)
INTERNALERROR>   File "/nix/store/j4gmpw127h71hfxbj06bsr4vgkfp9rif-python3.7-pytest-rerunfailures-8.0/lib/python3.7/site-packages/pytest_rerunfailures.py", line 194, in pytest_runtest_protocol
INTERNALERROR>     _remove_cached_results_from_failed_fixtures(item)
INTERNALERROR>   File "/nix/store/j4gmpw127h71hfxbj06bsr4vgkfp9rif-python3.7-pytest-rerunfailures-8.0/lib/python3.7/site-packages/pytest_rerunfailures.py", line 135, in _remove_cached_results_from_failed_fixtures
INTERNALERROR>     result, cache_key, err = getattr(fixture_def, cached_result)
INTERNALERROR> TypeError: cannot unpack non-iterable NoneType object
----------------------------- Captured stderr call -----------------------------
Traceback (most recent call last):
  File "/nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/pytester.py", line 932, in runpytest_inprocess
    reprec = self.inline_run(*args, **kwargs)
  File "/nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/pytester.py", line 898, in inline_run
    ret = pytest.main(list(args), plugins=plugins)
  File "/nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/config/__init__.py", line 125, in main
    config=config
  File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/hooks.py", line 286, in __call__
    return self._hookexec(self, self.get_hookimpls(), kwargs)
  File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 93, in _hookexec
    return self._inner_hookexec(hook, methods, kwargs)
  File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 87, in <lambda>
    firstresult=hook.spec.opts.get("firstresult") if hook.spec else False,
  File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 208, in _multicall
    return outcome.get_result()
  File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 80, in get_result
    raise ex[1].with_traceback(ex[2])
  File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 187, in _multicall
    res = hook_impl.function(*args)
  File "/nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/main.py", line 240, in pytest_cmdline_main
    return wrap_session(config, _main)
  File "/nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/main.py", line 229, in wrap_session
    session=session, exitstatus=session.exitstatus
  File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/hooks.py", line 286, in __call__
    return self._hookexec(self, self.get_hookimpls(), kwargs)
  File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 93, in _hookexec
    return self._inner_hookexec(hook, methods, kwargs)
  File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 337, in traced_hookexec
    return outcome.get_result()
  File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 80, in get_result
    raise ex[1].with_traceback(ex[2])
  File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 52, in from_call
    result = func()
  File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 335, in <lambda>
    outcome = _Result.from_call(lambda: oldcall(hook, hook_impls, kwargs))
  File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 87, in <lambda>
    firstresult=hook.spec.opts.get("firstresult") if hook.spec else False,
  File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 203, in _multicall
    gen.send(outcome)
  File "/nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/terminal.py", line 717, in pytest_sessionfinish
    outcome.get_result()
  File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 80, in get_result
    raise ex[1].with_traceback(ex[2])
  File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 187, in _multicall
    res = hook_impl.function(*args)
  File "/nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/runner.py", line 80, in pytest_sessionfinish
    session._setupstate.teardown_all()
  File "/nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/runner.py", line 335, in teardown_all
    self._pop_and_teardown()
  File "/nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/runner.py", line 310, in _pop_and_teardown
    self._teardown_with_finalization(colitem)
  File "/nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/runner.py", line 328, in _teardown_with_finalization
    self._callfinalizers(colitem)
  File "/nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/runner.py", line 325, in _callfinalizers
    raise exc
  File "/nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/runner.py", line 318, in _callfinalizers
    fin()
  File "/nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/fixtures.py", line 881, in finish
    hook.pytest_fixture_post_finalizer(fixturedef=self, request=request)
  File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/hooks.py", line 286, in __call__
    return self._hookexec(self, self.get_hookimpls(), kwargs)
  File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 93, in _hookexec
    return self._inner_hookexec(hook, methods, kwargs)
  File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 337, in traced_hookexec
    return outcome.get_result()
  File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 80, in get_result
    raise ex[1].with_traceback(ex[2])
  File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 52, in from_call
    result = func()
  File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 335, in <lambda>
    outcome = _Result.from_call(lambda: oldcall(hook, hook_impls, kwargs))
  File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 87, in <lambda>
    firstresult=hook.spec.opts.get("firstresult") if hook.spec else False,
  File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 208, in _multicall
    return outcome.get_result()
  File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 80, in get_result
    raise ex[1].with_traceback(ex[2])
  File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 187, in _multicall
    res = hook_impl.function(*args)
  File "/nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/setuponly.py", line 38, in pytest_fixture_post_finalizer
    if fixturedef.cached_result is not None:
AttributeError: 'FixtureDef' object has no attribute 'cached_result'
___________ test_rerun_on_class_scope_fixture_with_error_with_reruns ___________

testdir = <Testdir local('/build/pytest-of-nixbld/pytest-0/test_rerun_on_class_scope_fixture_with_error_with_reruns0')>

    def test_rerun_on_class_scope_fixture_with_error_with_reruns(testdir):
        """
        Case: Class scope fixture throwing error on the first execution for parametrized test
        """
        testdir.makepyfile("""
            import pytest

            pass_fixture = False

            class TestFoo(object):

                @pytest.fixture(scope="class")
                def setup_fixture(self):
                    global pass_fixture
                    if not pass_fixture:
                        pass_fixture = True
                        assert False
                    assert True
                @pytest.mark.parametrize('param', [1, 2, 3])
                def test_pass(self, setup_fixture, param):
                    assert param""")
        result = testdir.runpytest('--reruns', '1')
>       assert_outcomes(result, passed=3, rerun=1)

/build/pytest-rerunfailures-8.0/test_pytest_rerunfailures.py:319:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
/build/pytest-rerunfailures-8.0/test_pytest_rerunfailures.py:27: in assert_outcomes
    outcomes = result.parseoutcomes()
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = <RunResult ret=ExitCode.INTERNAL_ERROR len(stdout.lines)=59 len(stderr.lines)=82 duration=0.05s>

    def parseoutcomes(self) -> Dict[str, int]:
        """Return a dictionary of outcomestring->num from parsing the terminal
        output that the test process produced.

        """
        for line in reversed(self.outlines):
            if rex_session_duration.search(line):
                outcomes = rex_outcome.findall(line)
                ret = {noun: int(count) for (count, noun) in outcomes}
                break
        else:
>           raise ValueError("Pytest terminal summary report not found")
E           ValueError: Pytest terminal summary report not found

/nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/pytester.py:446: ValueError
----------------------------- Captured stdout call -----------------------------
============================= test session starts ==============================
platform linux -- Python 3.7.7, pytest-5.4.2, py-1.8.1, pluggy-0.13.1
rootdir: /build/pytest-of-nixbld/pytest-0/test_rerun_on_class_scope_fixture_with_error_with_reruns0
plugins: rerunfailures-8.0
collected 3 items

test_rerun_on_class_scope_fixture_with_error_with_reruns.py R
INTERNALERROR> Traceback (most recent call last):
INTERNALERROR>   File "/nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/main.py", line 191, in wrap_session
INTERNALERROR>     session.exitstatus = doit(config, session) or 0
INTERNALERROR>   File "/nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/main.py", line 247, in _main
INTERNALERROR>     config.hook.pytest_runtestloop(session=session)
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/hooks.py", line 286, in __call__
INTERNALERROR>     return self._hookexec(self, self.get_hookimpls(), kwargs)
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 93, in _hookexec
INTERNALERROR>     return self._inner_hookexec(hook, methods, kwargs)
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 337, in traced_hookexec
INTERNALERROR>     return outcome.get_result()
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 80, in get_result
INTERNALERROR>     raise ex[1].with_traceback(ex[2])
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 52, in from_call
INTERNALERROR>     result = func()
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 335, in <lambda>
INTERNALERROR>     outcome = _Result.from_call(lambda: oldcall(hook, hook_impls, kwargs))
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 87, in <lambda>
INTERNALERROR>     firstresult=hook.spec.opts.get("firstresult") if hook.spec else False,
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 208, in _multicall
INTERNALERROR>     return outcome.get_result()
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 80, in get_result
INTERNALERROR>     raise ex[1].with_traceback(ex[2])
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 187, in _multicall
INTERNALERROR>     res = hook_impl.function(*args)
INTERNALERROR>   File "/nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/main.py", line 272, in pytest_runtestloop
INTERNALERROR>     item.config.hook.pytest_runtest_protocol(item=item, nextitem=nextitem)
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/hooks.py", line 286, in __call__
INTERNALERROR>     return self._hookexec(self, self.get_hookimpls(), kwargs)
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 93, in _hookexec
INTERNALERROR>     return self._inner_hookexec(hook, methods, kwargs)
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 337, in traced_hookexec
INTERNALERROR>     return outcome.get_result()
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 80, in get_result
INTERNALERROR>     raise ex[1].with_traceback(ex[2])
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 52, in from_call
INTERNALERROR>     result = func()
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 335, in <lambda>
INTERNALERROR>     outcome = _Result.from_call(lambda: oldcall(hook, hook_impls, kwargs))
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 87, in <lambda>
INTERNALERROR>     firstresult=hook.spec.opts.get("firstresult") if hook.spec else False,
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 208, in _multicall
INTERNALERROR>     return outcome.get_result()
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 80, in get_result
INTERNALERROR>     raise ex[1].with_traceback(ex[2])
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 187, in _multicall
INTERNALERROR>     res = hook_impl.function(*args)
INTERNALERROR>   File "/nix/store/j4gmpw127h71hfxbj06bsr4vgkfp9rif-python3.7-pytest-rerunfailures-8.0/lib/python3.7/site-packages/pytest_rerunfailures.py", line 194, in pytest_runtest_protocol
INTERNALERROR>     _remove_cached_results_from_failed_fixtures(item)
INTERNALERROR>   File "/nix/store/j4gmpw127h71hfxbj06bsr4vgkfp9rif-python3.7-pytest-rerunfailures-8.0/lib/python3.7/site-packages/pytest_rerunfailures.py", line 135, in _remove_cached_results_from_failed_fixtures
INTERNALERROR>     result, cache_key, err = getattr(fixture_def, cached_result)
INTERNALERROR> TypeError: cannot unpack non-iterable NoneType object
----------------------------- Captured stderr call -----------------------------
Traceback (most recent call last):
  File "/nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/pytester.py", line 932, in runpytest_inprocess
    reprec = self.inline_run(*args, **kwargs)
  File "/nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/pytester.py", line 898, in inline_run
    ret = pytest.main(list(args), plugins=plugins)
  File "/nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/config/__init__.py", line 125, in main
    config=config
  File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/hooks.py", line 286, in __call__
    return self._hookexec(self, self.get_hookimpls(), kwargs)
  File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 93, in _hookexec
    return self._inner_hookexec(hook, methods, kwargs)
  File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 87, in <lambda>
    firstresult=hook.spec.opts.get("firstresult") if hook.spec else False,
  File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 208, in _multicall
    return outcome.get_result()
  File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 80, in get_result
    raise ex[1].with_traceback(ex[2])
  File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 187, in _multicall
    res = hook_impl.function(*args)
  File "/nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/main.py", line 240, in pytest_cmdline_main
    return wrap_session(config, _main)
  File "/nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/main.py", line 229, in wrap_session
    session=session, exitstatus=session.exitstatus
  File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/hooks.py", line 286, in __call__
    return self._hookexec(self, self.get_hookimpls(), kwargs)
  File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 93, in _hookexec
    return self._inner_hookexec(hook, methods, kwargs)
  File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 337, in traced_hookexec
    return outcome.get_result()
  File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 80, in get_result
    raise ex[1].with_traceback(ex[2])
  File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 52, in from_call
    result = func()
  File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 335, in <lambda>
    outcome = _Result.from_call(lambda: oldcall(hook, hook_impls, kwargs))
  File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 87, in <lambda>
    firstresult=hook.spec.opts.get("firstresult") if hook.spec else False,
  File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 203, in _multicall
    gen.send(outcome)
  File "/nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/terminal.py", line 717, in pytest_sessionfinish
    outcome.get_result()
  File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 80, in get_result
    raise ex[1].with_traceback(ex[2])
  File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 187, in _multicall
    res = hook_impl.function(*args)
  File "/nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/runner.py", line 80, in pytest_sessionfinish
    session._setupstate.teardown_all()
  File "/nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/runner.py", line 335, in teardown_all
    self._pop_and_teardown()
  File "/nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/runner.py", line 310, in _pop_and_teardown
    self._teardown_with_finalization(colitem)
  File "/nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/runner.py", line 328, in _teardown_with_finalization
    self._callfinalizers(colitem)
  File "/nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/runner.py", line 325, in _callfinalizers
    raise exc
  File "/nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/runner.py", line 318, in _callfinalizers
    fin()
  File "/nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/fixtures.py", line 881, in finish
    hook.pytest_fixture_post_finalizer(fixturedef=self, request=request)
  File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/hooks.py", line 286, in __call__
    return self._hookexec(self, self.get_hookimpls(), kwargs)
  File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 93, in _hookexec
    return self._inner_hookexec(hook, methods, kwargs)
  File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 337, in traced_hookexec
    return outcome.get_result()
  File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 80, in get_result
    raise ex[1].with_traceback(ex[2])
  File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 52, in from_call
    result = func()
  File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 335, in <lambda>
    outcome = _Result.from_call(lambda: oldcall(hook, hook_impls, kwargs))
  File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 87, in <lambda>
    firstresult=hook.spec.opts.get("firstresult") if hook.spec else False,
  File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 208, in _multicall
    return outcome.get_result()
  File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 80, in get_result
    raise ex[1].with_traceback(ex[2])
  File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 187, in _multicall
    res = hook_impl.function(*args)
  File "/nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/setuponly.py", line 38, in pytest_fixture_post_finalizer
    if fixturedef.cached_result is not None:
AttributeError: 'FixtureDef' object has no attribute 'cached_result'
___________________ test_rerun_on_module_fixture_with_reruns ___________________

testdir = <Testdir local('/build/pytest-of-nixbld/pytest-0/test_rerun_on_module_fixture_with_reruns0')>

    def test_rerun_on_module_fixture_with_reruns(testdir):
        """
        Case: Module scope fixture is not re-executed when class scope fixture throwing error on the first execution
        for parametrized test
        """
        testdir.makepyfile("""
            import pytest

            pass_fixture = False

            @pytest.fixture(scope='module')
            def module_fixture():
                assert not pass_fixture

            class TestFoo(object):
                @pytest.fixture(scope="class")
                def setup_fixture(self):
                    global pass_fixture
                    if not pass_fixture:
                        pass_fixture = True
                        assert False
                    assert True
                def test_pass_1(self, module_fixture, setup_fixture):
                    assert True

                def test_pass_2(self, module_fixture, setup_fixture):
                    assert True""")
        result = testdir.runpytest('--reruns', '1')
>       assert_outcomes(result, passed=2, rerun=1)

/build/pytest-rerunfailures-8.0/test_pytest_rerunfailures.py:350:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

result = <RunResult ret=ExitCode.INTERNAL_ERROR len(stdout.lines)=61 len(stderr.lines)=0 duration=0.57s>
passed = 2, skipped = 0, failed = 0, error = 0, xfailed = 0, xpassed = 0
rerun = 1

    def assert_outcomes(result, passed=1, skipped=0, failed=0, error=0, xfailed=0,
                        xpassed=0, rerun=0):
        outcomes = result.parseoutcomes()
>       assert outcomes.get('passed', 0) == passed
E       AssertionError: assert 0 == 2
E        +  where 0 = <built-in method get of dict object at 0x7ffff5839730>('passed', 0)
E        +    where <built-in method get of dict object at 0x7ffff5839730> = {'error': 1, 'rerun': 2}.get

/build/pytest-rerunfailures-8.0/test_pytest_rerunfailures.py:28: AssertionError
----------------------------- Captured stdout call -----------------------------
============================= test session starts ==============================
platform linux -- Python 3.7.7, pytest-5.4.2, py-1.8.1, pluggy-0.13.1
rootdir: /build/pytest-of-nixbld/pytest-0/test_rerun_on_module_fixture_with_reruns0
plugins: rerunfailures-8.0
collected 2 items

test_rerun_on_module_fixture_with_reruns.py RER
INTERNALERROR> Traceback (most recent call last):
INTERNALERROR>   File "/nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/main.py", line 191, in wrap_session
INTERNALERROR>     session.exitstatus = doit(config, session) or 0
INTERNALERROR>   File "/nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/main.py", line 247, in _main
INTERNALERROR>     config.hook.pytest_runtestloop(session=session)
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/hooks.py", line 286, in __call__
INTERNALERROR>     return self._hookexec(self, self.get_hookimpls(), kwargs)
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 93, in _hookexec
INTERNALERROR>     return self._inner_hookexec(hook, methods, kwargs)
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 337, in traced_hookexec
INTERNALERROR>     return outcome.get_result()
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 80, in get_result
INTERNALERROR>     raise ex[1].with_traceback(ex[2])
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 52, in from_call
INTERNALERROR>     result = func()
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 335, in <lambda>
INTERNALERROR>     outcome = _Result.from_call(lambda: oldcall(hook, hook_impls, kwargs))
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 87, in <lambda>
INTERNALERROR>     firstresult=hook.spec.opts.get("firstresult") if hook.spec else False,
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 208, in _multicall
INTERNALERROR>     return outcome.get_result()
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 80, in get_result
INTERNALERROR>     raise ex[1].with_traceback(ex[2])
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 187, in _multicall
INTERNALERROR>     res = hook_impl.function(*args)
INTERNALERROR>   File "/nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/main.py", line 272, in pytest_runtestloop
INTERNALERROR>     item.config.hook.pytest_runtest_protocol(item=item, nextitem=nextitem)
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/hooks.py", line 286, in __call__
INTERNALERROR>     return self._hookexec(self, self.get_hookimpls(), kwargs)
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 93, in _hookexec
INTERNALERROR>     return self._inner_hookexec(hook, methods, kwargs)
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 337, in traced_hookexec
INTERNALERROR>     return outcome.get_result()
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 80, in get_result
INTERNALERROR>     raise ex[1].with_traceback(ex[2])
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 52, in from_call
INTERNALERROR>     result = func()
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 335, in <lambda>
INTERNALERROR>     outcome = _Result.from_call(lambda: oldcall(hook, hook_impls, kwargs))
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 87, in <lambda>
INTERNALERROR>     firstresult=hook.spec.opts.get("firstresult") if hook.spec else False,
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 208, in _multicall
INTERNALERROR>     return outcome.get_result()
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 80, in get_result
INTERNALERROR>     raise ex[1].with_traceback(ex[2])
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 187, in _multicall
INTERNALERROR>     res = hook_impl.function(*args)
INTERNALERROR>   File "/nix/store/j4gmpw127h71hfxbj06bsr4vgkfp9rif-python3.7-pytest-rerunfailures-8.0/lib/python3.7/site-packages/pytest_rerunfailures.py", line 194, in pytest_runtest_protocol
INTERNALERROR>     _remove_cached_results_from_failed_fixtures(item)
INTERNALERROR>   File "/nix/store/j4gmpw127h71hfxbj06bsr4vgkfp9rif-python3.7-pytest-rerunfailures-8.0/lib/python3.7/site-packages/pytest_rerunfailures.py", line 135, in _remove_cached_results_from_failed_fixtures
INTERNALERROR>     result, cache_key, err = getattr(fixture_def, cached_result)
INTERNALERROR> TypeError: cannot unpack non-iterable NoneType object

========================== 1 error, 2 rerun in 0.53s ===========================
__________________ test_rerun_on_session_fixture_with_reruns ___________________

testdir = <Testdir local('/build/pytest-of-nixbld/pytest-0/test_rerun_on_session_fixture_with_reruns0')>

    def test_rerun_on_session_fixture_with_reruns(testdir):
        """
        Case: Module scope fixture is not re-executed when class scope fixture throwing error on the first execution
        for parametrized test
        """
        testdir.makepyfile("""
            import pytest

            pass_fixture = False

            @pytest.fixture(scope='session')
            def session_fixture():
                assert not pass_fixture

            class TestFoo(object):
                @pytest.fixture(scope="class")
                def setup_fixture(self):
                    global pass_fixture
                    if not pass_fixture:
                        pass_fixture = True
                        assert False
                    assert True

                def test_pass_1(self, session_fixture, setup_fixture):
                    assert True
                def test_pass_2(self, session_fixture, setup_fixture):
                    assert True""")
        result = testdir.runpytest('--reruns', '1')
>       assert_outcomes(result, passed=2, rerun=1)

/build/pytest-rerunfailures-8.0/test_pytest_rerunfailures.py:381:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

result = <RunResult ret=ExitCode.INTERNAL_ERROR len(stdout.lines)=61 len(stderr.lines)=0 duration=0.62s>
passed = 2, skipped = 0, failed = 0, error = 0, xfailed = 0, xpassed = 0
rerun = 1

    def assert_outcomes(result, passed=1, skipped=0, failed=0, error=0, xfailed=0,
                        xpassed=0, rerun=0):
        outcomes = result.parseoutcomes()
>       assert outcomes.get('passed', 0) == passed
E       AssertionError: assert 0 == 2
E        +  where 0 = <built-in method get of dict object at 0x7ffff5188460>('passed', 0)
E        +    where <built-in method get of dict object at 0x7ffff5188460> = {'error': 1, 'rerun': 2}.get

/build/pytest-rerunfailures-8.0/test_pytest_rerunfailures.py:28: AssertionError
----------------------------- Captured stdout call -----------------------------
============================= test session starts ==============================
platform linux -- Python 3.7.7, pytest-5.4.2, py-1.8.1, pluggy-0.13.1
rootdir: /build/pytest-of-nixbld/pytest-0/test_rerun_on_session_fixture_with_reruns0
plugins: rerunfailures-8.0
collected 2 items

test_rerun_on_session_fixture_with_reruns.py RER
INTERNALERROR> Traceback (most recent call last):
INTERNALERROR>   File "/nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/main.py", line 191, in wrap_session
INTERNALERROR>     session.exitstatus = doit(config, session) or 0
INTERNALERROR>   File "/nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/main.py", line 247, in _main
INTERNALERROR>     config.hook.pytest_runtestloop(session=session)
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/hooks.py", line 286, in __call__
INTERNALERROR>     return self._hookexec(self, self.get_hookimpls(), kwargs)
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 93, in _hookexec
INTERNALERROR>     return self._inner_hookexec(hook, methods, kwargs)
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 337, in traced_hookexec
INTERNALERROR>     return outcome.get_result()
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 80, in get_result
INTERNALERROR>     raise ex[1].with_traceback(ex[2])
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 52, in from_call
INTERNALERROR>     result = func()
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 335, in <lambda>
INTERNALERROR>     outcome = _Result.from_call(lambda: oldcall(hook, hook_impls, kwargs))
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 87, in <lambda>
INTERNALERROR>     firstresult=hook.spec.opts.get("firstresult") if hook.spec else False,
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 208, in _multicall
INTERNALERROR>     return outcome.get_result()
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 80, in get_result
INTERNALERROR>     raise ex[1].with_traceback(ex[2])
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 187, in _multicall
INTERNALERROR>     res = hook_impl.function(*args)
INTERNALERROR>   File "/nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/main.py", line 272, in pytest_runtestloop
INTERNALERROR>     item.config.hook.pytest_runtest_protocol(item=item, nextitem=nextitem)
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/hooks.py", line 286, in __call__
INTERNALERROR>     return self._hookexec(self, self.get_hookimpls(), kwargs)
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 93, in _hookexec
INTERNALERROR>     return self._inner_hookexec(hook, methods, kwargs)
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 337, in traced_hookexec
INTERNALERROR>     return outcome.get_result()
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 80, in get_result
INTERNALERROR>     raise ex[1].with_traceback(ex[2])
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 52, in from_call
INTERNALERROR>     result = func()
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 335, in <lambda>
INTERNALERROR>     outcome = _Result.from_call(lambda: oldcall(hook, hook_impls, kwargs))
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/manager.py", line 87, in <lambda>
INTERNALERROR>     firstresult=hook.spec.opts.get("firstresult") if hook.spec else False,
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 208, in _multicall
INTERNALERROR>     return outcome.get_result()
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 80, in get_result
INTERNALERROR>     raise ex[1].with_traceback(ex[2])
INTERNALERROR>   File "/nix/store/wpbmhcdq7h2191q3yczfr5sz1bswhryg-python3.7-pluggy-0.13.1/lib/python3.7/site-packages/pluggy/callers.py", line 187, in _multicall
INTERNALERROR>     res = hook_impl.function(*args)
INTERNALERROR>   File "/nix/store/j4gmpw127h71hfxbj06bsr4vgkfp9rif-python3.7-pytest-rerunfailures-8.0/lib/python3.7/site-packages/pytest_rerunfailures.py", line 194, in pytest_runtest_protocol
INTERNALERROR>     _remove_cached_results_from_failed_fixtures(item)
INTERNALERROR>   File "/nix/store/j4gmpw127h71hfxbj06bsr4vgkfp9rif-python3.7-pytest-rerunfailures-8.0/lib/python3.7/site-packages/pytest_rerunfailures.py", line 135, in _remove_cached_results_from_failed_fixtures
INTERNALERROR>     result, cache_key, err = getattr(fixture_def, cached_result)
INTERNALERROR> TypeError: cannot unpack non-iterable NoneType object

========================== 1 error, 2 rerun in 0.59s ===========================
=============================== warnings summary ===============================
test_pytest_rerunfailures.py: 37 tests with warnings
  /nix/store/aw0fzbx9l8d9hcdjf49q5z5hpfjsswl9-python3.7-pytest-5.4.2/lib/python3.7/site-packages/_pytest/compat.py:333: PytestDeprecationWarning: The TerminalReporter.writer attribute is deprecated, use TerminalReporter._tw instead at your own risk.
  See https://docs.pytest.org/en/latest/deprecations.html#terminalreporter-writer for more information.
    return getattr(object, name, default)

-- Docs: https://docs.pytest.org/en/latest/warnings.html
=========================== short test summary info ============================
FAILED test_pytest_rerunfailures.py::test_rerun_on_setup_class_with_error_with_reruns
FAILED test_pytest_rerunfailures.py::test_rerun_on_class_scope_fixture_with_error_with_reruns
FAILED test_pytest_rerunfailures.py::test_rerun_on_module_fixture_with_reruns
FAILED test_pytest_rerunfailures.py::test_rerun_on_session_fixture_with_reruns
================== 4 failed, 33 passed, 37 warnings in 3.40s ===================
builder for '/nix/store/jl4ilf8543n12hap1fknyn87kzcjal4m-python3.7-pytest-rerunfailures-8.0.drv' failed with exit code 1
error: build of '/nix/store/jl4ilf8543n12hap1fknyn87kzcjal4m-python3.7-pytest-rerunfailures-8.0.drv' failed
```
**To Reproduce**
Steps to reproduce the behavior:
1. Try to build `python3Packages.pytest-rerunfailures` on current `master` (9ef0636f1598a16d247cec6a4ec6893821631654) or on current `nixos-unstable` (467ce5a9f45aaf96110b41eb863a56866e1c2c3c), e.g. by running
   ```bash
   nix-build -I nixpkgs=. -A python3Packages.pytest-rerunfailures
   ```
   in an appropriate nixpkgs checkout, or by running
   ```bash
   nix-build -I nixpkgs=channel:nixos-unstable -A python3Packages.pytest-rerunfailures
   ```
**Expected behavior**
Package is being built

**Screenshots**
n/a

**Additional context**

This occurs with all Python 3 versions in nixpkgs:

- `python35`
- `python36`
- `python37` alias `python3`
- `python38`
- `python39`

It does **not** occur with Python 2.7 (`python`)

As [pytest-rerunfailures 9.0 added support from PyTest 5.4](https://github.com/pytest-dev/pytest-rerunfailures/blob/master/CHANGES.rst#90-2020-03-18), but NixPkgs [is still on pytest-rerunfailures 8.0](https://github.com/NixOS/nixpkgs/blob/9ef0636f1598a16d247cec6a4ec6893821631654/pkgs/development/python-modules/pytest-rerunfailures/default.nix#L5), the bump of PyTest to 5.4 might have cause this issue. Though why wasn't it caught by `nixpkgs-review` and/or `ofborg`?

**Notify maintainers**
(`pythonPackages.pytest-rerunfailures` currently [has no maintainers](https://github.com/NixOS/nixpkgs/blob/9ef0636f1598a16d247cec6a4ec6893821631654/pkgs/development/python-modules/pytest-rerunfailures/default.nix#L24).)

[`pythonPackages.pytest` maintainers](https://github.com/NixOS/nixpkgs/blob/9ef0636f1598a16d247cec6a4ec6893821631654/pkgs/development/python-modules/pytest/default.nix#L66): @domenkozar @lovek323 @madjar @lsix

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.43, NixOS, 20.09pre227577.135073a87b7 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.5`
 - channels(root): `"nixos-20.09pre228204.467ce5a9f45, nixos-unstable-20.09pre218613.ae6bdcc5358"`
 - channels(das-g): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - python35Packages.pytest-rerunfailures
  - python36Packages.pytest-rerunfailures
  - python3Packages.pytest-rerunfailures
  - python37Packages.pytest-rerunfailures
  - python38Packages.pytest-rerunfailures
  - python39Packages.pytest-rerunfailures
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/89508
