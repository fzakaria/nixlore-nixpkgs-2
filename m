From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.numpy: 1.21.5 -> 1.23.1
Date: Mon, 07 Mar 2022 00:09:02 +0000
Message-ID: <156578.c1060070963@nixpkgs.nixlore.dev>
In-Reply-To: <156578@nixpkgs.nixlore.dev>
References: <156578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156578#issuecomment-1060070963
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Valgrind revealed more in the end:
```
==401176== Invalid write of size 4
==401176==    at 0x174EF025: dlar1v_ (in /nix/store/413dlxvbzrsfaakf00ffsgw7f1qapx3f-lapack-3/lib/liblapack.so.3)
==401176==    by 0x174F5ED8: dlarrv_ (in /nix/store/413dlxvbzrsfaakf00ffsgw7f1qapx3f-lapack-3/lib/liblapack.so.3)
==401176==    by 0x1756F766: dstemr_ (in /nix/store/413dlxvbzrsfaakf00ffsgw7f1qapx3f-lapack-3/lib/liblapack.so.3)
==401176==    by 0x1752F5DE: dsyevr_ (in /nix/store/413dlxvbzrsfaakf00ffsgw7f1qapx3f-lapack-3/lib/liblapack.so.3)
==401176==    by 0x273B45E0: f2py_rout__flapack_dsyevr (in /nix/store/gmcby9wc7c5agdilcqq8ngzvn0psz2gy-python3.9-scipy-1.8.0/lib/python3.9/site-packages/scipy/linalg/_flapack.cpython-39-x86_64-linux-gnu.so)
==401176==    by 0x4906AA8: PyObject_Call (in /nix/store/adnh88kc6cf2dc8fqfyvjmyyd86v52qn-python3-3.9.10/lib/libpython3.9.so.1.0)
==401176==    by 0x48BBE0C: _PyEval_EvalFrameDefault (in /nix/store/adnh88kc6cf2dc8fqfyvjmyyd86v52qn-python3-3.9.10/lib/libpython3.9.so.1.0)
==401176==    by 0x4A08E5B: _PyEval_EvalCode (in /nix/store/adnh88kc6cf2dc8fqfyvjmyyd86v52qn-python3-3.9.10/lib/libpython3.9.so.1.0)
==401176==    by 0x4A0925D: _PyFunction_Vectorcall (in /nix/store/adnh88kc6cf2dc8fqfyvjmyyd86v52qn-python3-3.9.10/lib/libpython3.9.so.1.0)
==401176==    by 0x48BFA94: _PyEval_EvalFrameDefault (in /nix/store/adnh88kc6cf2dc8fqfyvjmyyd86v52qn-python3-3.9.10/lib/libpython3.9.so.1.0)
==401176==    by 0x48B9A82: function_code_fastcall (in /nix/store/adnh88kc6cf2dc8fqfyvjmyyd86v52qn-python3-3.9.10/lib/libpython3.9.so.1.0)
==401176==    by 0x48C040E: _PyEval_EvalFrameDefault (in /nix/store/adnh88kc6cf2dc8fqfyvjmyyd86v52qn-python3-3.9.10/lib/libpython3.9.so.1.0)
==401176==  Address 0x39eefb44 is 0 bytes after a block of size 4 alloc'd
==401176==    at 0x483F79B: malloc (in /nix/store/d1i8s1hzz72zdkcbzriqf18sgwp8fik6-valgrind-3.18.1/libexec/valgrind/vgpreload_memcheck-amd64-linux.so)
==401176==    by 0x15E2D2E3: default_malloc (in /nix/store/fc68hcyr0cphb6mx7n9nngriill2azxw-python3.9-numpy-1.22.2/lib/python3.9/site-packages/numpy/core/_multiarray_umath.cpython-39-x86_64-linux-gnu.so)
==401176==    by 0x15E2D9FE: PyDataMem_UserNEW (in /nix/store/fc68hcyr0cphb6mx7n9nngriill2azxw-python3.9-numpy-1.22.2/lib/python3.9/site-packages/numpy/core/_multiarray_umath.cpython-39-x86_64-linux-gnu.so)
==401176==    by 0x15E8C6F5: PyArray_NewFromDescr_int (in /nix/store/fc68hcyr0cphb6mx7n9nngriill2azxw-python3.9-numpy-1.22.2/lib/python3.9/site-packages/numpy/core/_multiarray_umath.cpython-39-x86_64-linux-gnu.so)
==401176==    by 0x15E8C85F: PyArray_New (in /nix/store/fc68hcyr0cphb6mx7n9nngriill2azxw-python3.9-numpy-1.22.2/lib/python3.9/site-packages/numpy/core/_multiarray_umath.cpython-39-x86_64-linux-gnu.so)
==401176==    by 0x2746E2EB: array_from_pyobj (in /nix/store/gmcby9wc7c5agdilcqq8ngzvn0psz2gy-python3.9-scipy-1.8.0/lib/python3.9/site-packages/scipy/linalg/_flapack.cpython-39-x86_64-linux-gnu.so)
==401176==    by 0x273B44FD: f2py_rout__flapack_dsyevr (in /nix/store/gmcby9wc7c5agdilcqq8ngzvn0psz2gy-python3.9-scipy-1.8.0/lib/python3.9/site-packages/scipy/linalg/_flapack.cpython-39-x86_64-linux-gnu.so)
==401176==    by 0x4906AA8: PyObject_Call (in /nix/store/adnh88kc6cf2dc8fqfyvjmyyd86v52qn-python3-3.9.10/lib/libpython3.9.so.1.0)
==401176==    by 0x48BBE0C: _PyEval_EvalFrameDefault (in /nix/store/adnh88kc6cf2dc8fqfyvjmyyd86v52qn-python3-3.9.10/lib/libpython3.9.so.1.0)
==401176==    by 0x4A08E5B: _PyEval_EvalCode (in /nix/store/adnh88kc6cf2dc8fqfyvjmyyd86v52qn-python3-3.9.10/lib/libpython3.9.so.1.0)
==401176==    by 0x4A0925D: _PyFunction_Vectorcall (in /nix/store/adnh88kc6cf2dc8fqfyvjmyyd86v52qn-python3-3.9.10/lib/libpython3.9.so.1.0)
==401176==    by 0x48BFA94: _PyEval_EvalFrameDefault (in /nix/store/adnh88kc6cf2dc8fqfyvjmyyd86v52qn-python3-3.9.10/lib/libpython3.9.so.1.0)
==401176== 
==401176== Invalid read of size 4
==401176==    at 0x174F5F24: dlarrv_ (in /nix/store/413dlxvbzrsfaakf00ffsgw7f1qapx3f-lapack-3/lib/liblapack.so.3)
==401176==    by 0x1756F766: dstemr_ (in /nix/store/413dlxvbzrsfaakf00ffsgw7f1qapx3f-lapack-3/lib/liblapack.so.3)
==401176==    by 0x1752F5DE: dsyevr_ (in /nix/store/413dlxvbzrsfaakf00ffsgw7f1qapx3f-lapack-3/lib/liblapack.so.3)
==401176==    by 0x273B45E0: f2py_rout__flapack_dsyevr (in /nix/store/gmcby9wc7c5agdilcqq8ngzvn0psz2gy-python3.9-scipy-1.8.0/lib/python3.9/site-packages/scipy/linalg/_flapack.cpython-39-x86_64-linux-gnu.so)
==401176==    by 0x4906AA8: PyObject_Call (in /nix/store/adnh88kc6cf2dc8fqfyvjmyyd86v52qn-python3-3.9.10/lib/libpython3.9.so.1.0)
==401176==    by 0x48BBE0C: _PyEval_EvalFrameDefault (in /nix/store/adnh88kc6cf2dc8fqfyvjmyyd86v52qn-python3-3.9.10/lib/libpython3.9.so.1.0)
==401176==    by 0x4A08E5B: _PyEval_EvalCode (in /nix/store/adnh88kc6cf2dc8fqfyvjmyyd86v52qn-python3-3.9.10/lib/libpython3.9.so.1.0)
==401176==    by 0x4A0925D: _PyFunction_Vectorcall (in /nix/store/adnh88kc6cf2dc8fqfyvjmyyd86v52qn-python3-3.9.10/lib/libpython3.9.so.1.0)
==401176==    by 0x48BFA94: _PyEval_EvalFrameDefault (in /nix/store/adnh88kc6cf2dc8fqfyvjmyyd86v52qn-python3-3.9.10/lib/libpython3.9.so.1.0)
==401176==    by 0x48B9A82: function_code_fastcall (in /nix/store/adnh88kc6cf2dc8fqfyvjmyyd86v52qn-python3-3.9.10/lib/libpython3.9.so.1.0)
==401176==    by 0x48C040E: _PyEval_EvalFrameDefault (in /nix/store/adnh88kc6cf2dc8fqfyvjmyyd86v52qn-python3-3.9.10/lib/libpython3.9.so.1.0)
==401176==    by 0x4A08E5B: _PyEval_EvalCode (in /nix/store/adnh88kc6cf2dc8fqfyvjmyyd86v52qn-python3-3.9.10/lib/libpython3.9.so.1.0)
==401176==  Address 0x39eefb44 is 0 bytes after a block of size 4 alloc'd
==401176==    at 0x483F79B: malloc (in /nix/store/d1i8s1hzz72zdkcbzriqf18sgwp8fik6-valgrind-3.18.1/libexec/valgrind/vgpreload_memcheck-amd64-linux.so)
==401176==    by 0x15E2D2E3: default_malloc (in /nix/store/fc68hcyr0cphb6mx7n9nngriill2azxw-python3.9-numpy-1.22.2/lib/python3.9/site-packages/numpy/core/_multiarray_umath.cpython-39-x86_64-linux-gnu.so)
==401176==    by 0x15E2D9FE: PyDataMem_UserNEW (in /nix/store/fc68hcyr0cphb6mx7n9nngriill2azxw-python3.9-numpy-1.22.2/lib/python3.9/site-packages/numpy/core/_multiarray_umath.cpython-39-x86_64-linux-gnu.so)
==401176==    by 0x15E8C6F5: PyArray_NewFromDescr_int (in /nix/store/fc68hcyr0cphb6mx7n9nngriill2azxw-python3.9-numpy-1.22.2/lib/python3.9/site-packages/numpy/core/_multiarray_umath.cpython-39-x86_64-linux-gnu.so)
==401176==    by 0x15E8C85F: PyArray_New (in /nix/store/fc68hcyr0cphb6mx7n9nngriill2azxw-python3.9-numpy-1.22.2/lib/python3.9/site-packages/numpy/core/_multiarray_umath.cpython-39-x86_64-linux-gnu.so)
==401176==    by 0x2746E2EB: array_from_pyobj (in /nix/store/gmcby9wc7c5agdilcqq8ngzvn0psz2gy-python3.9-scipy-1.8.0/lib/python3.9/site-packages/scipy/linalg/_flapack.cpython-39-x86_64-linux-gnu.so)
==401176==    by 0x273B44FD: f2py_rout__flapack_dsyevr (in /nix/store/gmcby9wc7c5agdilcqq8ngzvn0psz2gy-python3.9-scipy-1.8.0/lib/python3.9/site-packages/scipy/linalg/_flapack.cpython-39-x86_64-linux-gnu.so)
==401176==    by 0x4906AA8: PyObject_Call (in /nix/store/adnh88kc6cf2dc8fqfyvjmyyd86v52qn-python3-3.9.10/lib/libpython3.9.so.1.0)
==401176==    by 0x48BBE0C: _PyEval_EvalFrameDefault (in /nix/store/adnh88kc6cf2dc8fqfyvjmyyd86v52qn-python3-3.9.10/lib/libpython3.9.so.1.0)
==401176==    by 0x4A08E5B: _PyEval_EvalCode (in /nix/store/adnh88kc6cf2dc8fqfyvjmyyd86v52qn-python3-3.9.10/lib/libpython3.9.so.1.0)
==401176==    by 0x4A0925D: _PyFunction_Vectorcall (in /nix/store/adnh88kc6cf2dc8fqfyvjmyyd86v52qn-python3-3.9.10/lib/libpython3.9.so.1.0)
==401176==    by 0x48BFA94: _PyEval_EvalFrameDefault (in /nix/store/adnh88kc6cf2dc8fqfyvjmyyd86v52qn-python3-3.9.10/lib/libpython3.9.so.1.0)
==401176== 
==401176== Invalid read of size 4
==401176==    at 0x174F71DA: dlarrv_ (in /nix/store/413dlxvbzrsfaakf00ffsgw7f1qapx3f-lapack-3/lib/liblapack.so.3)
==401176==    by 0x1756F766: dstemr_ (in /nix/store/413dlxvbzrsfaakf00ffsgw7f1qapx3f-lapack-3/lib/liblapack.so.3)
==401176==    by 0x1752F5DE: dsyevr_ (in /nix/store/413dlxvbzrsfaakf00ffsgw7f1qapx3f-lapack-3/lib/liblapack.so.3)
==401176==    by 0x273B45E0: f2py_rout__flapack_dsyevr (in /nix/store/gmcby9wc7c5agdilcqq8ngzvn0psz2gy-python3.9-scipy-1.8.0/lib/python3.9/site-packages/scipy/linalg/_flapack.cpython-39-x86_64-linux-gnu.so)
==401176==    by 0x4906AA8: PyObject_Call (in /nix/store/adnh88kc6cf2dc8fqfyvjmyyd86v52qn-python3-3.9.10/lib/libpython3.9.so.1.0)
==401176==    by 0x48BBE0C: _PyEval_EvalFrameDefault (in /nix/store/adnh88kc6cf2dc8fqfyvjmyyd86v52qn-python3-3.9.10/lib/libpython3.9.so.1.0)
==401176==    by 0x4A08E5B: _PyEval_EvalCode (in /nix/store/adnh88kc6cf2dc8fqfyvjmyyd86v52qn-python3-3.9.10/lib/libpython3.9.so.1.0)
==401176==    by 0x4A0925D: _PyFunction_Vectorcall (in /nix/store/adnh88kc6cf2dc8fqfyvjmyyd86v52qn-python3-3.9.10/lib/libpython3.9.so.1.0)
==401176==    by 0x48BFA94: _PyEval_EvalFrameDefault (in /nix/store/adnh88kc6cf2dc8fqfyvjmyyd86v52qn-python3-3.9.10/lib/libpython3.9.so.1.0)
==401176==    by 0x48B9A82: function_code_fastcall (in /nix/store/adnh88kc6cf2dc8fqfyvjmyyd86v52qn-python3-3.9.10/lib/libpython3.9.so.1.0)
==401176==    by 0x48C040E: _PyEval_EvalFrameDefault (in /nix/store/adnh88kc6cf2dc8fqfyvjmyyd86v52qn-python3-3.9.10/lib/libpython3.9.so.1.0)
==401176==    by 0x4A08E5B: _PyEval_EvalCode (in /nix/store/adnh88kc6cf2dc8fqfyvjmyyd86v52qn-python3-3.9.10/lib/libpython3.9.so.1.0)
==401176==  Address 0x39eefb44 is 0 bytes after a block of size 4 alloc'd
==401176==    at 0x483F79B: malloc (in /nix/store/d1i8s1hzz72zdkcbzriqf18sgwp8fik6-valgrind-3.18.1/libexec/valgrind/vgpreload_memcheck-amd64-linux.so)
==401176==    by 0x15E2D2E3: default_malloc (in /nix/store/fc68hcyr0cphb6mx7n9nngriill2azxw-python3.9-numpy-1.22.2/lib/python3.9/site-packages/numpy/core/_multiarray_umath.cpython-39-x86_64-linux-gnu.so)
==401176==    by 0x15E2D9FE: PyDataMem_UserNEW (in /nix/store/fc68hcyr0cphb6mx7n9nngriill2azxw-python3.9-numpy-1.22.2/lib/python3.9/site-packages/numpy/core/_multiarray_umath.cpython-39-x86_64-linux-gnu.so)
==401176==    by 0x15E8C6F5: PyArray_NewFromDescr_int (in /nix/store/fc68hcyr0cphb6mx7n9nngriill2azxw-python3.9-numpy-1.22.2/lib/python3.9/site-packages/numpy/core/_multiarray_umath.cpython-39-x86_64-linux-gnu.so)
==401176==    by 0x15E8C85F: PyArray_New (in /nix/store/fc68hcyr0cphb6mx7n9nngriill2azxw-python3.9-numpy-1.22.2/lib/python3.9/site-packages/numpy/core/_multiarray_umath.cpython-39-x86_64-linux-gnu.so)
==401176==    by 0x2746E2EB: array_from_pyobj (in /nix/store/gmcby9wc7c5agdilcqq8ngzvn0psz2gy-python3.9-scipy-1.8.0/lib/python3.9/site-packages/scipy/linalg/_flapack.cpython-39-x86_64-linux-gnu.so)
==401176==    by 0x273B44FD: f2py_rout__flapack_dsyevr (in /nix/store/gmcby9wc7c5agdilcqq8ngzvn0psz2gy-python3.9-scipy-1.8.0/lib/python3.9/site-packages/scipy/linalg/_flapack.cpython-39-x86_64-linux-gnu.so)
==401176==    by 0x4906AA8: PyObject_Call (in /nix/store/adnh88kc6cf2dc8fqfyvjmyyd86v52qn-python3-3.9.10/lib/libpython3.9.so.1.0)
==401176==    by 0x48BBE0C: _PyEval_EvalFrameDefault (in /nix/store/adnh88kc6cf2dc8fqfyvjmyyd86v52qn-python3-3.9.10/lib/libpython3.9.so.1.0)
==401176==    by 0x4A08E5B: _PyEval_EvalCode (in /nix/store/adnh88kc6cf2dc8fqfyvjmyyd86v52qn-python3-3.9.10/lib/libpython3.9.so.1.0)
==401176==    by 0x4A0925D: _PyFunction_Vectorcall (in /nix/store/adnh88kc6cf2dc8fqfyvjmyyd86v52qn-python3-3.9.10/lib/libpython3.9.so.1.0)
==401176==    by 0x48BFA94: _PyEval_EvalFrameDefault (in /nix/store/adnh88kc6cf2dc8fqfyvjmyyd86v52qn-python3-3.9.10/lib/libpython3.9.so.1.0)

...
```
Full python-annotated stack trace for the first of these: https://gist.github.com/risicle/b52b924f4e7353f1b306645499cb2e60

Assembly listing of write:
```
   0x00000000174ef00b <+1723>:  movsd  xmm8,QWORD PTR [rip+0x5f52b4]        # 0x17ae42c8
   0x00000000174ef014 <+1732>:  mov    ecx,DWORD PTR [rax]
   0x00000000174ef016 <+1734>:  mov    rax,QWORD PTR [rsp+0x120]
   0x00000000174ef01e <+1742>:  movsd  QWORD PTR [r11],xmm8
   0x00000000174ef023 <+1747>:  mov    DWORD PTR [rax],ecx
=> 0x00000000174ef025 <+1749>:  mov    DWORD PTR [rax+0x4],esi
```
Could it be trying to write a 64bit value into a 32bit allocation?
