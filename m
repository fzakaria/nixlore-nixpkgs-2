From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osc-lib: unstable-2022-03-09 -> 2.8.0
Date: Sat, 20 May 2023 12:32:07 +0000
Message-ID: <232619.c1555902041@nixpkgs.nixlore.dev>
In-Reply-To: <232619@nixpkgs.nixlore.dev>
References: <232619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232619#issuecomment-1555902041
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build python311Packages.osc-lib

fails for me on macos 10.15 (though `python310Packages` variant passes :shrug: )

```
{0} osc_lib.tests.test_shell.TestShellCliPrecedence.test_shell_args_precedence_1 [0.035138s] ... FAILED

Captured traceback:
~~~~~~~~~~~~~~~~~~~
    Traceback (most recent call last):

      File "/nix/store/7fkcip5klr0gksrjgdb3xf0wiz89mdak-python3-3.11.3/lib/python3.11/unittest/mock.py", line 1369, in patched
    return func(*newargs, **newkeywargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

      File "/private/tmp/nix-build-python3.11-osc-lib-2.8.0.drv-0/source/osc_lib/tests/test_shell.py", line 521, in test_shell_args_precedence_1
    _shell.client_manager.region_name,
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

    AttributeError: 'NoneType' object has no attribute 'region_name'
```
