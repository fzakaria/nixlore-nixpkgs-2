From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixops / python2.7-cffi fails to build on unstable
Date: Mon, 11 Jan 2021 12:19:41 +0000
Message-ID: <108964.c757916726@nixpkgs.nixlore.dev>
In-Reply-To: <108964@nixpkgs.nixlore.dev>
References: <108964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108964#issuecomment-757916726
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


The issue is caused by the recent change to `gcc10`. The `python2` function `ctypes.util.find_library` uses `gcc` to search for available libraries. During it's tests, the `cffi` module tries to load the `c` library.
With `gcc9`, it finds `libc.so.6` from the python executable `RUNPATH`, which is fine.
With `gcc10`, it finds `libc.so` from the python executable `RUNPATH`, but this file is broken:

```
$ cat /nix/store/rqrklqsvw4ydpcg5kdcvn506fhcbqxk2-glibc-2.32-10/lib/libc.so
/* GNU ld script
   Use the shared library, but some functions are only in
   the static library, so try that secondarily.  */
OUTPUT_FORMAT(elf64-x86-64)
GROUP ( /nix/store/rqrklqsvw4ydpcg5kdcvn506fhcbqxk2-glibc-2.32-10/lib/libc.so.6 /nix/store/rqrklqsvw4ydpcg5kdcvn506fhcbqxk2-glibc-2.32-10/lib/libc_nonshared.a  AS_NEEDED ( /nix/store/rqrklqsvw4ydpcg5kdcvn506fhcbqxk2-glibc-2.32-10/lib/ld-linux-x86-64.so.2 ) )
```

There are 2 other libraries in `glibc` which are linker scripts:
```
$ file /nix/store/rqrklqsvw4ydpcg5kdcvn506fhcbqxk2-glibc-2.32-10/lib/* | grep ASCII
/nix/store/rqrklqsvw4ydpcg5kdcvn506fhcbqxk2-glibc-2.32-10/lib/libc.so: ASCII text
/nix/store/rqrklqsvw4ydpcg5kdcvn506fhcbqxk2-glibc-2.32-10/lib/libgcc_s.so: ASCII text
/nix/store/rqrklqsvw4ydpcg5kdcvn506fhcbqxk2-glibc-2.32-10/lib/libm.so: ASCII text
```

This should fixed in the `glibc` build.
