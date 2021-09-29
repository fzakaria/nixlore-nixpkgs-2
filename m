From: "queezle42" <queezle42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_13: Fix the build on AArch64
Date: Wed, 29 Sep 2021 00:44:59 +0000
Message-ID: <136574.c929729519@nixpkgs.nixlore.dev>
In-Reply-To: <136574@nixpkgs.nixlore.dev>
References: <136574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136574#issuecomment-929729519
X-GitHub-Login: queezle42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately it now fails during the linking:
> 
> ```
> collect2: error: ld returned 1 exit status

Before that message I'm seeing many errors similar to:
```
[...]/bin/ld: AArch64PBQPRegAlloc.cpp:([...]): undefined reference to `__aarch64_ldadd4_acq_rel'
```

Cursory research seems to indicate this is caused by `-moutline-atomics` ([docs](https://gcc.gnu.org/onlinedocs/gcc/AArch64-Options.html)), which is enabled by default in newer GCCs.

Because the build is targeting the _base_ ARMv8.0 instruction set atomic operations are not guaranteed to be available (they are part of Armv8.1-A), so helpers from `libgcc` are injected for atomic operations (which then fail to link).

Potential fixes include setting `-mno-outline-atomics`, targeting a higher version of the instruction set (I'm assuming this wouldn't be acceptable for nixpkgs?) or figuring out what leads to the linker failures.

---

I just tried to build llvm using GCC11 with `-mno-outline-atomics` ([commit](https://github.com/queezle42/nixpkgs/commit/3ab056bc78bb247f5d513c32dd83f715506c59e2)). Linking worked, but tests failed:

```
llvm> LLVM :: CodeGen/ARM/vararg_no_start.ll              Exception in thread Thread-3:
llvm> Traceback (most recent call last):
llvm>   File "/nix/store/8zhpsi47a8v89l23fzplan67gmx7x0b5-python3-3.9.6/lib/python3.9/threading.py", line 973, in _bootstrap_inner
llvm>     self.run()
llvm>   File "/nix/store/8zhpsi47a8v89l23fzplan67gmx7x0b5-python3-3.9.6/lib/python3.9/threading.py", line 910, in run
llvm>     self._target(*self._args, **self._kwargs)
llvm>   File "/nix/store/8zhpsi47a8v89l23fzplan67gmx7x0b5-python3-3.9.6/lib/python3.9/multiprocessing/pool.py", line 576, in _handle_results
llvm>     task = get()
llvm>   File "/nix/store/8zhpsi47a8v89l23fzplan67gmx7x0b5-python3-3.9.6/lib/python3.9/multiprocessing/connection.py", line 256, in recv
llvm>     return _ForkingPickler.loads(buf.getbuffer())
llvm> _pickle.UnpicklingError: invalid load key, '\x00'.
```

I'll try GCC10 next.
