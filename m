From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.datadog: 0.39.0 -> 0.40.0
Date: Tue, 13 Apr 2021 08:08:29 +0000
Message-ID: <112713.c818537443@nixpkgs.nixlore.dev>
In-Reply-To: <112713@nixpkgs.nixlore.dev>
References: <112713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112713#issuecomment-818537443
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Error build on Python 2.7:
```
============================= test session starts ==============================
platform linux2 -- Python 2.7.18, pytest-4.6.11, py-1.9.0, pluggy-0.13.1
rootdir: /build/datadog-0.40.0
plugins: vcr-1.0.2
collected 171 items / 2 deselected / 169 selected

tests/integration/test_freezer.py .                                      [  0%]
tests/integration/api/test_api.py ssssssssssssssssssssssssss             [ 15%]
tests/integration/api/test_aws_integration.py ssssss                     [ 19%]
tests/integration/api/test_aws_logs.py ssss                              [ 21%]
tests/integration/api/test_azure_integration.py s                        [ 22%]
tests/integration/api/test_gcp_integration.py s                          [ 23%]
tests/integration/api/test_synthetics.py sssss                           [ 26%]
tests/integration/dogshell/test_dogshell.py sssssssssss                  [ 32%]
tests/performance/test_statsd_thread_safety.py ......FF.                 [ 37%]
tests/unit/api/test_api.py ............................................  [ 63%]
tests/unit/dogwrap/test_dogwrap.py ............                          [ 71%]
tests/unit/threadstats/test_threadstats.py ........................      [ 85%]
tests/unit/util/test_cli.py .........                                    [ 90%]
tests/unit/util/test_format.py ................                          [100%]

=================================== FAILURES ===================================
________ TestDogStatsdThreadSafety.test_timed_context_manager_threaded _________
/nix/store/1dhrmd56q78nk73dah0ifwpa6ryg5ps7-python2.7-mock-3.0.5/lib/python2.7/site-packages/mock/mock.py:1322: in patched
    arg = patching.__enter__()
/nix/store/1dhrmd56q78nk73dah0ifwpa6ryg5ps7-python2.7-mock-3.0.5/lib/python2.7/site-packages/mock/mock.py:1394: in __enter__
    original, local = self.get_original()
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = <mock.mock._patch object at 0x7ffff609bd90>

    def get_original(self):
        target = self.getter()
        name = self.attribute

        original = DEFAULT
        local = False

        try:
            original = target.__dict__[name]
        except (AttributeError, KeyError):
            original = getattr(target, name, DEFAULT)
        else:
            local = True

        if name in _builtins and isinstance(target, ModuleType):
            self.create = True

        if not self.create and original is DEFAULT:
            raise AttributeError(
>               "{} does not have the attribute {!r}".format(target, name)
            )
E           AttributeError: <module 'datadog.dogstatsd.context' from '/build/datadog-0.40.0/datadog/dogstatsd/context.py'> does not have the attribute 'time'

/nix/store/1dhrmd56q78nk73dah0ifwpa6ryg5ps7-python2.7-mock-3.0.5/lib/python2.7/site-packages/mock/mock.py:1368: AttributeError
___________ TestDogStatsdThreadSafety.test_timed_decorator_threaded ____________
/nix/store/1dhrmd56q78nk73dah0ifwpa6ryg5ps7-python2.7-mock-3.0.5/lib/python2.7/site-packages/mock/mock.py:1322: in patched
    arg = patching.__enter__()
/nix/store/1dhrmd56q78nk73dah0ifwpa6ryg5ps7-python2.7-mock-3.0.5/lib/python2.7/site-packages/mock/mock.py:1394: in __enter__
    original, local = self.get_original()
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = <mock.mock._patch object at 0x7ffff609bd50>

    def get_original(self):
        target = self.getter()
        name = self.attribute

        original = DEFAULT
        local = False

        try:
            original = target.__dict__[name]
        except (AttributeError, KeyError):
            original = getattr(target, name, DEFAULT)
        else:
            local = True

        if name in _builtins and isinstance(target, ModuleType):
            self.create = True

        if not self.create and original is DEFAULT:
            raise AttributeError(
>               "{} does not have the attribute {!r}".format(target, name)
            )
E           AttributeError: <module 'datadog.dogstatsd.context' from '/build/datadog-0.40.0/datadog/dogstatsd/context.py'> does not have the attribute 'time'

/nix/store/1dhrmd56q78nk73dah0ifwpa6ryg5ps7-python2.7-mock-3.0.5/lib/python2.7/site-packages/mock/mock.py:1368: AttributeError
=============================== warnings summary ===============================
/nix/store/vrf44xw21j7p8knrdjkslyf9rz39kwla-python2.7-pytest-4.6.11/lib/python2.7/site-packages/_pytest/mark/structures.py:335
  /nix/store/vrf44xw21j7p8knrdjkslyf9rz39kwla-python2.7-pytest-4.6.11/lib/python2.7/site-packages/_pytest/mark/structures.py:335: PytestUnknownMarkWarning: Unknown pytest.mark.admin_needed - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/latest/m$
    PytestUnknownMarkWarning,

```
