From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python Updates 2022-06-01 (was: python3: 3.9 -> 3.10)
Date: Wed, 08 Jun 2022 10:16:17 +0000
Message-ID: <175805.c1149730388@nixpkgs.nixlore.dev>
In-Reply-To: <175805@nixpkgs.nixlore.dev>
References: <175805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175805#issuecomment-1149730388
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `thrift` package, which is a reverse-dep of `arrow-cpp`, fails during the python test. cc @bjornfor
```pytb
416/416 Test #416: python_test ......................***Failed    1.72 sec
Testing TBinaryAccelerated
Starting Benchmarks
HolyMoley Standard = 0.810447
HolyMoley Acceler. = 0.043564
FastStruct Standard = 0.185290
FastStruct Acceler. = 0.015597
Testing TCompactAccelerated
Traceback (most recent call last):
  File "/build/thrift-0.16.0/test/py/FastbinaryTest.py", line 255, in <module>
    do_test(TCompactProtocolAccelerated, TCompactProtocol)
  File "/build/thrift-0.16.0/test/py/FastbinaryTest.py", line 218, in do_test
    Test(fast, slow).do_test()
  File "/build/thrift-0.16.0/test/py/FastbinaryTest.py", line 184, in do_test
    self._check_read(rshuge)
  File "/build/thrift-0.16.0/test/py/FastbinaryTest.py", line 162, in _check_read
    c.read(prot)
  File "/build/thrift-0.16.0/build/test/py/gen-py-default/DebugProtoTest/ttypes.py", line 900, in read
    iprot._fast_decode(self, iprot, [self.__class__, self.thrift_spec])
SystemError: PY_SSIZE_T_CLEAN macro must be defined for '#' formats
*** FAILED ***
LIBDIR: /build/thrift-0.16.0/lib/py/build/lib.linux-x86_64-3.10
PY_GEN: gen-py-default
SCRIPT: FastbinaryTest.py
----------------
 Executing individual test scripts with various generated code directories
 Directories to be tested: gen-py-default, gen-py-slots, gen-py-oldstyle, gen-py-no_utf8strings, gen-py-dynamic, gen-py-dynamicslots
 Scripts to be tested: FastbinaryTest.py, TestFrozen.py, TestRenderedDoubleConstants.py, TSimpleJSONProtocolTest.py, SerializationTest.py, TestEof.py, TestSyntax.py, TestSocket.py
----------------

Testing script: /nix/store/ngxk330mm695j9gmrpzngj4v5fcdskzz-python3-3.10.4-env/bin/python3.10 /build/thrift-0.16.0/test/py/FastbinaryTest.py
----
Traceback (most recent call last):
  File "/build/thrift-0.16.0/test/py/RunClientServer.py", line 323, in <module>
    sys.exit(main())
  File "/build/thrift-0.16.0/test/py/RunClientServer.py", line 302, in main
    runScriptTest(options.libdir, options.gen_base, genpydir, script)
  File "/build/thrift-0.16.0/test/py/RunClientServer.py", line 103, in runScriptTest
    raise Exception("Script subprocess failed, retcode=%d, args: %s" % (ret, ' '.join(script_args)))
Exception: Script subprocess failed, retcode=1, args: /nix/store/ngxk330mm695j9gmrpzngj4v5fcdskzz-python3-3.10.4-env/bin/python3.10 /build/thrift-0.16.0/test/py/FastbinaryTest.py
