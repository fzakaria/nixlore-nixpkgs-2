From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.typing-extensions: 4.5.0 -> 4.7.1
Date: Wed, 19 Jul 2023 09:34:34 +0000
Message-ID: <243861.c1641755257@nixpkgs.nixlore.dev>
In-Reply-To: <243861@nixpkgs.nixlore.dev>
References: <243861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243861#issuecomment-1641755257
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says f87ce0b9fdcc07b8f8cdc0265e600aa75d515cc4 `python3Packages.typing-extensions: 4.5.0 -> 4.7.1` broke `python310Packages.mypy` build in `staging` as:
```
$ nix build --no-link -f. python310Packages.mypy -L
...
=================================== FAILURES ===================================
___________________ StubtestUnit.test_runtime_typing_objects ___________________
[gw15] linux -- Python 3.10.12 /nix/store/cgr52a75vfdcxj0mfwrv3vr4652x9ap3-python3-3.10.12/bin/python3.10
args = (<mypy.test.teststubtest.StubtestUnit testMethod=test_runtime_typing_objects>,)
kwargs = {}
cases = [<mypy.test.teststubtest.Case object at 0x7fffeefe5330>, <mypy.test.teststubtest.Case object at 0x7fffeefe55d0>, <mypy.test.teststubtest.Case object at 0x7fffeefe5570>]
expected_errors = set()
c = <mypy.test.teststubtest.Case object at 0x7fffeefe5570>, @py_assert1 = False
@py_format3 = "{'test_module...ocol_attrs__'} == set()\n~Extra items in the left set:\n~'test_module.X.__callable_proto_members_only__'\n~'test_module.X.__protocol_attrs__'\n~Use -v to get more diff"
@py_format5 = "test_module.X.__callable_proto_members_only__\n~test_module.X.__protocol_attrs__\n~\n>assert {'test_module...ocol_att... set:\n~'test_module.X.__callable_proto_members_only__'\n~'test_module.X.__protocol_attrs__'\n~Use -v to get more diff"
output = 'test_module.X.__callable_proto_members_only__\ntest_module.X.__protocol_attrs__\n'
actual_errors = {'test_module.X.__callable_proto_members_only__', 'test_module.X.__protocol_attrs__'}

    def test(*args: Any, **kwargs: Any) -> None:
        cases = list(fn(*args, **kwargs))
        expected_errors = set()
        for c in cases:
            if c.error is None:
                continue
            expected_error = c.error
            if expected_error == "":
                expected_error = TEST_MODULE_NAME
            elif not expected_error.startswith(f"{TEST_MODULE_NAME}."):
                expected_error = f"{TEST_MODULE_NAME}.{expected_error}"
            assert expected_error not in expected_errors, (
                "collect_cases merges cases into a single stubtest invocation; we already "
                "expect an error for {}".format(expected_error)
            )
            expected_errors.add(expected_error)
        output = run_stubtest(
            stub="\n\n".join(textwrap.dedent(c.stub.lstrip("\n")) for c in cases),
            runtime="\n\n".join(textwrap.dedent(c.runtime.lstrip("\n")) for c in cases),
            options=["--generate-allowlist"],
        )

        actual_errors = set(output.splitlines())
>       assert actual_errors == expected_errors, output
E       AssertionError: test_module.X.__callable_proto_members_only__
E         test_module.X.__protocol_attrs__
E
E       assert {'test_module...ocol_attrs__'} == set()
E         Extra items in the left set:
E         'test_module.X.__callable_proto_members_only__'
E         'test_module.X.__protocol_attrs__'
E         Use -v to get more diff

mypy/test/teststubtest.py:172: AssertionError
=========================== short test summary info ============================
FAILED mypy/test/teststubtest.py::StubtestUnit::test_runtime_typing_objects
===== 1 failed, 10730 passed, 332 skipped, 10 xfailed in 312.50s (0:05:12) =====
```
