From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pynndescent: 0.5.8 -> 0.5.10
Date: Fri, 25 Aug 2023 05:49:45 +0000
Message-ID: <248481.c1692798657@nixpkgs.nixlore.dev>
In-Reply-To: <248481@nixpkgs.nixlore.dev>
References: <248481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248481#issuecomment-1692798657
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it's something related to that. Here's a backtrace without any debugging symbols (haven't figured out how to do that) or any sophistication:
```
pynndescent-aarch64-linux> pynndescent/tests/test_distances.py ......................
pynndescent-aarch64-linux> Program received signal SIGSEGV, Segmentation fault.
pynndescent-aarch64-linux> 0x00000508c85f7c08 in ?? ()
pynndescent-aarch64-linux> --Type <RET> for more, q to quit, c to continue without paging--#0  0x00000508c85f7c08 in ?? ()
pynndescent-aarch64-linux> #1  0x0000ffffe58a4424 in NRT_MemInfo_call_dtor ()
pynndescent-aarch64-linux>    from /nix/store/qj7qj2c431jb7xfwiz8gl6p59pvyw0m6-python3.10-numba-unstable-2023-08-02/lib/python3.10/site-packages/numba/core/runtime/_nrt_python.cpython-310-aarch64-linux-gnu.so
pynndescent-aarch64-linux> #2  0x0000fffff71aa660 in pynndescent::sparse::sparse_canberra[abi:v107][abi:c8tJTIcFKzyF2ILShI4CrgQElQb6HczSBAA_3d](Array<int, 1, C, mutable, aligned>, Array<float, 1, C, mutable, aligned>, Array<int, 1, C, mutable, aligned>, Array<float, 1, C, mutable, aligned>) ()
pynndescent-aarch64-linux> #3  0x0000fffff71aaa70 in cpython::pynndescent::sparse::sparse_canberra[abi:v107][abi:c8tJTIcFKzyF2ILShI4CrgQElQb6HczSBAA_3d](Array<int, 1, C, mutable, aligned>, Array<float, 1, C, mutable, aligned>, Array<int, 1, C, mutable, aligned>, Array<float, 1, C, mutable, aligned>) ()
pynndescent-aarch64-linux> #4  0x0000ffffe5c043e0 in call_cfunc(Dispatcher*, _object*, _object*, _object*, _object*) ()
pynndescent-aarch64-linux>    from /nix/store/qj7qj2c431jb7xfwiz8gl6p59pvyw0m6-python3.10-numba-unstable-2023-08-02/lib/python3.10/site-packages/numba/_dispatcher.cpython-310-aarch64-linux-gnu.so
pynndescent-aarch64-linux> #5  0x0000ffffe5c047a8 in compile_and_invoke(Dispatcher*, _object*, _object*, _object*) ()
pynndescent-aarch64-linux>    from /nix/store/qj7qj2c431jb7xfwiz8gl6p59pvyw0m6-python3.10-numba-unstable-2023-08-02/lib/python3.10/site-packages/numba/_dispatcher.cpython-310-aarch64-linux-gnu.so
pynndescent-aarch64-linux> --Type <RET> for more, q to quit, c to continue without paging--#6  0x0000ffffe5c04a90 in Dispatcher_call(Dispatcher*, _object*, _object*) ()
pynndescent-aarch64-linux>    from /nix/store/qj7qj2c431jb7xfwiz8gl6p59pvyw0m6-python3.10-numba-unstable-2023-08-02/lib/python3.10/site-packages/numba/_dispatcher.cpython-310-aarch64-linux-gnu.so
pynndescent-aarch64-linux> #7  0x0000fffff7c54ad8 in _PyObject_MakeTpCall ()
pynndescent-aarch64-linux>    from /nix/store/w9n23r5v993f26iawpqzm7cn200k0zdg-python3-3.10.12/lib/libpython3.10.so.1.0
pynndescent-aarch64-linux> #8  0x0000fffff7bfeac0 in call_function ()
pynndescent-aarch64-linux>    from /nix/store/w9n23r5v993f26iawpqzm7cn200k0zdg-python3-3.10.12/lib/libpython3.10.so.1.0
pynndescent-aarch64-linux> #9  0x0000fffff7c01d54 in _PyEval_EvalFrameDefault ()
pynndescent-aarch64-linux>    from /nix/store/w9n23r5v993f26iawpqzm7cn200k0zdg-python3-3.10.12/lib/libpython3.10.so.1.0
pynndescent-aarch64-linux> #10 0x0000fffff7da61a4 in _PyEval_Vector ()
```
