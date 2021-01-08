From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mathics: init at 1.1.1
Date: Fri, 08 Jan 2021 08:41:47 +0000
Message-ID: <107652.c756627585@nixpkgs.nixlore.dev>
In-Reply-To: <107652@nixpkgs.nixlore.dev>
References: <107652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107652#issuecomment-756627585
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 107652` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- mathics
```
/nix/store/cf88yvm21kwal2bvgk8pgyjsbw3v0ixj-python3-3.8.6/lib/python3.8/multiprocessing/context.py:224: in _Popen
    return _default_context.get_context().Process._Popen(process_obj)
/nix/store/cf88yvm21kwal2bvgk8pgyjsbw3v0ixj-python3-3.8.6/lib/python3.8/multiprocessing/context.py:284: in _Popen
    return Popen(process_obj)
/nix/store/cf88yvm21kwal2bvgk8pgyjsbw3v0ixj-python3-3.8.6/lib/python3.8/multiprocessing/popen_spawn_posix.py:32: in __init__
    super().__init__(process_obj)
/nix/store/cf88yvm21kwal2bvgk8pgyjsbw3v0ixj-python3-3.8.6/lib/python3.8/multiprocessing/popen_fork.py:19: in __init__
    self._launch(process_obj)
/nix/store/cf88yvm21kwal2bvgk8pgyjsbw3v0ixj-python3-3.8.6/lib/python3.8/multiprocessing/popen_spawn_posix.py:47: in _launch
    reduction.dump(process_obj, fp)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

obj = <Process name='Process-1' parent=27042 initial>
file = <_io.BytesIO object at 0x111f9adb0>, protocol = None

    def dump(obj, file, protocol=None):
        '''Replacement for pickle.dump() using ForkingPickler.'''
>       ForkingPickler(file, protocol).dump(obj)
E       AttributeError: Can't pickle local object 'test_multiprocessing.<locals>.sync_process'

/nix/store/cf88yvm21kwal2bvgk8pgyjsbw3v0ixj-python3-3.8.6/lib/python3.8/multiprocessing/reduction.py:60: AttributeError
=============================== warnings summary ===============================
tests/test_sync.py::test_sync_to_async
  /private/tmp/nix-build-python3.8-asgiref-3.3.1.drv-0/source/tests/test_sync.py:45: DeprecationWarning: Using the default executor that is not an instance of ThreadPoolExecutor is deprecated and will be prohibited in Python 3.9
    loop.set_default_executor(old_executor)

tests/test_sync.py::test_sync_to_async_method_decorator
  /nix/store/cf88yvm21kwal2bvgk8pgyjsbw3v0ixj-python3-3.8.6/lib/python3.8/socket.py:573: RuntimeWarning: coroutine 'test_stateless_server.<locals>.app' was never awaited
    b = socket(family, type, proto, b.detach())

-- Docs: https://docs.pytest.org/en/stable/warnings.html
=========================== short test summary info ============================
FAILED tests/test_sync.py::test_multiprocessing - AttributeError: Can't pickl...
=================== 1 failed, 45 passed, 2 warnings in 7.97s ===================
builder for '/nix/store/w205iyhh4zgrchzq6xcihkgakf67cgd9-python3.8-asgiref-3.3.1.drv' failed with exit code 1
cannot build derivation '/nix/store/rnajanby6yib8j04ryhrnrjbbpk1399i-python3-3.8.6-env.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/apsjmgss9hhx4pdqkj12n5kgh2nwrk25-python3.8-Django-3.1.5.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/vdni85y07sl4cym5bsp0p323dgspilyd-mathics-1.1.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/vdni85y07sl4cym5bsp0p323dgspilyd-mathics-1.1.1.drv' failed
```
Can you disable that test for darwin?
