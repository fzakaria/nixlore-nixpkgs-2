From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/home-assistant: harden systemd service
Date: Sun, 25 Apr 2021 17:25:44 +0000
Message-ID: <120526.c826359009@nixpkgs.nixlore.dev>
In-Reply-To: <120526@nixpkgs.nixlore.dev>
References: <120526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120526#issuecomment-826359009
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Core dump at my parents setup.

```
(gdb) bt full
#0  0x00007fdc8c223299 in syscall () from /nix/store/v8q6nxyppy1myi3rxni2080bv8s9jxiy-glibc-2.32-40/lib/libc.so.6
No symbol table info available.
#1  0x00007fdc52616cd6 in alloc_mmap () from /nix/store/79491jwy14lbfrhbwwl6jr6qnkkrrwb8-lapack-3/lib/liblapack.so.3
No symbol table info available.
#2  0x00007fdc526170d2 in blas_memory_alloc () from /nix/store/79491jwy14lbfrhbwwl6jr6qnkkrrwb8-lapack-3/lib/liblapack.so.3
No symbol table info available.
#3  0x00007fdc52617765 in adjust_thread_buffers () from /nix/store/79491jwy14lbfrhbwwl6jr6qnkkrrwb8-lapack-3/lib/liblapack.so.3
No symbol table info available.
#4  0x00007fdc52617bf0 in blas_thread_init () from /nix/store/79491jwy14lbfrhbwwl6jr6qnkkrrwb8-lapack-3/lib/liblapack.so.3
No symbol table info available.
#5  0x00007fdc523e507f in gotoblas_init () from /nix/store/79491jwy14lbfrhbwwl6jr6qnkkrrwb8-lapack-3/lib/liblapack.so.3
No symbol table info available.
#6  0x00007fdc8c8be9ee in call_init () from /nix/store/v8q6nxyppy1myi3rxni2080bv8s9jxiy-glibc-2.32-40/lib/ld-linux-x86-64.so.2
No symbol table info available.
#7  0x00007fdc8c8bead4 in _dl_init () from /nix/store/v8q6nxyppy1myi3rxni2080bv8s9jxiy-glibc-2.32-40/lib/ld-linux-x86-64.so.2
No symbol table info available.
#8  0x00007fdc8c25f0bc in _dl_catch_exception () from /nix/store/v8q6nxyppy1myi3rxni2080bv8s9jxiy-glibc-2.32-40/lib/libc.so.6
No symbol table info available.
#9  0x00007fdc8c8c2d88 in dl_open_worker () from /nix/store/v8q6nxyppy1myi3rxni2080bv8s9jxiy-glibc-2.32-40/lib/ld-linux-x86-64.so.2
No symbol table info available.
#10 0x00007fdc8c25f075 in _dl_catch_exception () from /nix/store/v8q6nxyppy1myi3rxni2080bv8s9jxiy-glibc-2.32-40/lib/libc.so.6
No symbol table info available.
#11 0x00007fdc8c8c25dd in _dl_open () from /nix/store/v8q6nxyppy1myi3rxni2080bv8s9jxiy-glibc-2.32-40/lib/ld-linux-x86-64.so.2
No symbol table info available.
#12 0x00007fdc8c500246 in dlopen_doit () from /nix/store/v8q6nxyppy1myi3rxni2080bv8s9jxiy-glibc-2.32-40/lib/libdl.so.2
No symbol table info available.
#13 0x00007fdc8c25f075 in _dl_catch_exception () from /nix/store/v8q6nxyppy1myi3rxni2080bv8s9jxiy-glibc-2.32-40/lib/libc.so.6
No symbol table info available.
#14 0x00007fdc8c25f10f in _dl_catch_error () from /nix/store/v8q6nxyppy1myi3rxni2080bv8s9jxiy-glibc-2.32-40/lib/libc.so.6
No symbol table info available.
#15 0x00007fdc8c5008f5 in _dlerror_run () from /nix/store/v8q6nxyppy1myi3rxni2080bv8s9jxiy-glibc-2.32-40/lib/libdl.so.2
No symbol table info available.
#16 0x00007fdc8c5002c6 in dlopen@@GLIBC_2.2.5 () from /nix/store/v8q6nxyppy1myi3rxni2080bv8s9jxiy-glibc-2.32-40/lib/libdl.so.2
No symbol table info available.
#17 0x00007fdc8c700533 in _PyImport_FindSharedFuncptr () from /nix/store/q6gfck5czr67090pwm53xrdyhpg6bx67-python3-3.8.9/lib/libpython3.8.so.1.0
No symbol table info available.
#18 0x00007fdc8c6ca4ac in _PyImport_LoadDynamicModuleWithSpec () from /nix/store/q6gfck5czr67090pwm53xrdyhpg6bx67-python3-3.8.9/lib/libpython3.8.so.1.0
No symbol table info available.
#19 0x00007fdc8c6c7f95 in _imp_create_dynamic () from /nix/store/q6gfck5czr67090pwm53xrdyhpg6bx67-python3-3.8.9/lib/libpython3.8.so.1.0
No symbol table info available.
#20 0x00007fdc8c609323 in cfunction_vectorcall_FASTCALL () from /nix/store/q6gfck5czr67090pwm53xrdyhpg6bx67-python3-3.8.9/lib/libpython3.8.so.1.0
No symbol table info available.
#21 0x00007fdc8c5c518f in PyVectorcall_Call () from /nix/store/q6gfck5czr67090pwm53xrdyhpg6bx67-python3-3.8.9/lib/libpython3.8.so.1.0
No symbol table info available.
#22 0x00007fdc8c59dd68 in _PyEval_EvalFrameDefault () from /nix/store/q6gfck5czr67090pwm53xrdyhpg6bx67-python3-3.8.9/lib/libpython3.8.so.1.0
No symbol table info available.
#23 0x00007fdc8c6a30af in _PyEval_EvalCodeWithName () from /nix/store/q6gfck5czr67090pwm53xrdyhpg6bx67-python3-3.8.9/lib/libpython3.8.so.1.0
No symbol table info available.
#24 0x00007fdc8c5c30d1 in _PyFunction_Vectorcall () from /nix/store/q6gfck5czr67090pwm53xrdyhpg6bx67-python3-3.8.9/lib/libpython3.8.so.1.0
No symbol table info available.
#25 0x00007fdc8c595dad in call_function () from /nix/store/q6gfck5czr67090pwm53xrdyhpg6bx67-python3-3.8.9/lib/libpython3.8.so.1.0
```
