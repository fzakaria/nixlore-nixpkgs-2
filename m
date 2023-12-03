From: "w4" <w4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fahclient: 7.6.21 -> 8.1.18
Date: Sun, 03 Dec 2023 22:45:37 +0000
Message-ID: <246832.c1837625014@nixpkgs.nixlore.dev>
In-Reply-To: <246832@nixpkgs.nixlore.dev>
References: <246832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246832#issuecomment-1837625014
X-GitHub-Login: w4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change allows fah-client to boot and retrieve work, however the application impurely pulls in a worker client at runtime which fails to start, it's not immediately clear as to why:

```
$ pwd
/var/lib/foldingathome/cores/fahcore-a8-lin-64bit-avx2_256-0.0.12

$ ./FahCore_a8 --help
-bash: ./FahCore_a8: cannot execute: required file not found

$ ldd FahCore_a8
	linux-vdso.so.1 (0x00007ffe687bc000)
	libpthread.so.0 => /nix/store/qn3ggz5sf3hkjs2c797xf7nan3amdxmp-glibc-2.38-27/lib/libpthread.so.0 (0x00007f9857196000)
	libdl.so.2 => /nix/store/qn3ggz5sf3hkjs2c797xf7nan3amdxmp-glibc-2.38-27/lib/libdl.so.2 (0x00007f9857191000)
	libm.so.6 => /nix/store/qn3ggz5sf3hkjs2c797xf7nan3amdxmp-glibc-2.38-27/lib/libm.so.6 (0x00007f98570b1000)
	libc.so.6 => /nix/store/qn3ggz5sf3hkjs2c797xf7nan3amdxmp-glibc-2.38-27/lib/libc.so.6 (0x00007f9856ec9000)
	/lib64/ld-linux-x86-64.so.2 => /nix/store/qn3ggz5sf3hkjs2c797xf7nan3amdxmp-glibc-2.38-27/lib64/ld-linux-x86-64.so.2 (0x00007f985719d000)
```

Edit: nvm, it's the interpreter `ldd` lies and says it's being resolved to the store properly but it isn't. I suppose this is why the package was using buildFHSEnv prior to this change and marked as unfree.

```
$ patchelf --set-interpreter /nix/store/4nlgxhb09sdr51nc9hdm8az5b08vzkgx-glibc-2.35-163/lib64/ld-linux-x86-64.so.2 FahCore_a8

$ ./FahCore_a8  --help
Usage: ./FahCore_a8 [OPTIONS]...
```
