From: "justinmoon" <justinmoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.uvloop: fix tests on Darwin
Date: Fri, 25 Feb 2022 20:19:24 +0000
Message-ID: <161611.c1051216276@nixpkgs.nixlore.dev>
In-Reply-To: <161611@nixpkgs.nixlore.dev>
References: <161611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161611#issuecomment-1051216276
X-GitHub-Login: justinmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finally found my exact stacktrace: 
```
Traceback (most recent call last):
  File "/private/tmp/nix-build-python3.9-uvloop-0.16.0.drv-0/tmp.qq6MRjVHIU/tests/test_context.py", line 487, in test_create_ssl_server_manua
    self._run_server_test(test, use_ssl='yes')
  File "/private/tmp/nix-build-python3.9-uvloop-0.16.0.drv-0/tmp.qq6MRjVHIU/tests/test_context.py", line 342, in _run_server_test
    return self._run_test(test, **switches)
  File "/private/tmp/nix-build-python3.9-uvloop-0.16.0.drv-0/tmp.qq6MRjVHIU/tests/test_context.py", line 312, in _run_test
    self.loop.run_until_complete(test())
  File "uvloop/loop.pyx", line 1501, in uvloop.loop.Loop.run_until_complete
  File "/private/tmp/nix-build-python3.9-uvloop-0.16.0.drv-0/tmp.qq6MRjVHIU/tests/test_context.py", line 308, in test
    await method(cvar=cvar, **values)
  File "/private/tmp/nix-build-python3.9-uvloop-0.16.0.drv-0/tmp.qq6MRjVHIU/tests/test_context.py", line 335, in test
    await method(s=s, **values)
  File "/private/tmp/nix-build-python3.9-uvloop-0.16.0.drv-0/tmp.qq6MRjVHIU/tests/test_context.py", line 485, in test
    self.assertFalse(proto.data_received_fut.done())
  File "/nix/store/llqjaw6wamkksidg7i0l9kjdaggsawjj-python3-3.9.10/lib/python3.9/unittest/case.py", line 682, in assertFalse
    raise self.failureException(msg)
AssertionError: True is not false
```

Maybe I hit a separate bug? I don't see `OSError: AF_UNIX path too long` anywhere ...
