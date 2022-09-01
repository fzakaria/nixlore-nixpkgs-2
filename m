From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] bcc: 0.24.0 -> 0.25.0; bpftrace: 0.15.0 -> 0.16.0
Date: Thu, 01 Sep 2022 07:46:33 +0000
Message-ID: <189078.c1233881773@nixpkgs.nixlore.dev>
In-Reply-To: <189078@nixpkgs.nixlore.dev>
References: <189078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189078#issuecomment-1233881773
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears that `bpftrace` patches no longer applies: https://logs.nix.ci/?attempt_id=ab0981dc-bf6d-478a-a0b7-82fad974f116&key=nixos%2Fnixpkgs.189078

```
...
...
/nix/store/drg8q3m0qkr5dkmdvzd9xvxvgmbbacmg-go-md2man-2.0.2/bin/go-md2man -in oci-seccomp-bpf-hook.md -out oci-seccomp-bpf-hook.1
make[1]: Leaving directory '/build/source/docs'
GO111MODULE=on go build -mod=vendor -mod=vendor -o bin/oci-seccomp-bpf-hook -ldflags "-X main.version=v1.2.6" github.com/containers/oci-seccomp-bpf-hook
unpacking sources
unpacking source archive /nix/store/qhfambdxj83m1bc240c87bkf30m5pjzv-source
source root is source
patching sources
applying patch /nix/store/fxvvv7qqkpgrmw6mz0ssf3r8ly84jpky-binutils-2.39.patch
patching file CMakeLists.txt
Reversed (or previously applied) patch detected!  Assume -R? [n] 
Apply anyway? [n] 
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file CMakeLists.txt.rej
patching file cmake/FindLibBfd.cmake
Reversed (or previously applied) patch detected!  Assume -R? [n] 
Apply anyway? [n] 
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file cmake/FindLibBfd.cmake.rej
patching file src/bfd-disasm.cpp
Reversed (or previously applied) patch detected!  Assume -R? [n] 
Apply anyway? [n] 
Skipping patch.
2 out of 2 hunks ignored -- saving rejects to file src/bfd-disasm.cpp.rej
# github.com/iovisor/gobpf/bcc
vendor/github.com/iovisor/gobpf/bcc/module.go:230:132: not enough arguments in call to (_C2func_bcc_func_load)
        have (unsafe.Pointer, _Ctype_int, *_Ctype_char, *_Ctype_struct_bpf_insn, _Ctype_int, *_Ctype_char, _Ctype_uint, _Ctype_int, *_Ctype_char, _Ctype_uint, nil)
        want (unsafe.Pointer, _Ctype_int, *_Ctype_char, *_Ctype_struct_bpf_insn, _Ctype_int, *_Ctype_char, _Ctype_uint, _Ctype_int, *_Ctype_char, _Ctype_uint, *_Ctype_char, _Ctype_int)
make: *** [Makefile:49: binary] Error 2
error: builder for '/nix/store/mjwyx1afanfnypamvmh4d70497cs3iz6-oci-seccomp-bpf-hook-1.2.6.drv' failed with exit code 2;
       last 10 log lines:
       > make -C docs PREFIX=/usr/local
       > make[1]: Entering directory '/build/source/docs'
       > /nix/store/drg8q3m0qkr5dkmdvzd9xvxvgmbbacmg-go-md2man-2.0.2/bin/go-md2man -in oci-seccomp-bpf-hook.md -out oci-seccomp-bpf-hook.1
       > make[1]: Leaving directory '/build/source/docs'
       > GO111MODULE=on go build -mod=vendor -mod=vendor -o bin/oci-seccomp-bpf-hook -ldflags "-X main.version=v1.2.6" github.com/containers/oci-seccomp-bpf-hook
       > # github.com/iovisor/gobpf/bcc
       > vendor/github.com/iovisor/gobpf/bcc/module.go:230:132: not enough arguments in call to (_C2func_bcc_func_load)
       >     have (unsafe.Pointer, _Ctype_int, *_Ctype_char, *_Ctype_struct_bpf_insn, _Ctype_int, *_Ctype_char, _Ctype_uint, _Ctype_int, *_Ctype_char, _Ctype_uint, nil)
       >    want (unsafe.Pointer, _Ctype_int, *_Ctype_char, *_Ctype_struct_bpf_insn, _Ctype_int, *_Ctype_char, _Ctype_uint, _Ctype_int, *_Ctype_char, _Ctype_uint, *_Ctype_char, _Ctype_int)
       > make: *** [Makefile:49: binary] Error 2
       For full logs, run 'nix log /nix/store/mjwyx1afanfnypamvmh4d70497cs3iz6-oci-seccomp-bpf-hook-1.2.6.drv'.
error: builder for '/nix/store/afhmbqbf5q3rd9b45i7gir8f7p7vj0g9-bpftrace-0.16.0.drv' failed with exit code 1;
       last 10 log lines:
       > patching file cmake/FindLibBfd.cmake
       > Reversed (or previously applied) patch detected!  Assume -R? [n]
       > Apply anyway? [n]
       > Skipping patch.
       > 1 out of 1 hunk ignored -- saving rejects to file cmake/FindLibBfd.cmake.rej
       > patching file src/bfd-disasm.cpp
       > Reversed (or previously applied) patch detected!  Assume -R? [n]
       > Apply anyway? [n]
       > Skipping patch.
       > 2 out of 2 hunks ignored -- saving rejects to file src/bfd-disasm.cpp.rej
       For full logs, run 'nix log /nix/store/afhmbqbf5q3rd9b45i7gir8f7p7vj0g9-bpftrace-0.16.0.drv'.
error: build of '/nix/store/afhmbqbf5q3rd9b45i7gir8f7p7vj0g9-bpftrace-0.16.0.drv', '/nix/store/mjwyx1afanfnypamvmh4d70497cs3iz6-oci-seccomp-bpf-hook-1.2.6.drv' failed
       > Apply anyway? [n],       > Skipping patch.,       > 1 out of 1 hunk ignored -- saving rejects to file cmake/FindLibBfd.cmake.rej,       > patching file src/bfd-disasm.cpp,       > Reversed (or previously applied) patch detected!  Assume -R? [n],       > Apply anyway? [n],       > Skipping patch.,       > 2 out of 2 hunks ignored -- saving rejects to file src/bfd-disasm.cpp.rej,       For full logs, run 'nix log /nix/store/afhmbqbf5q3rd9b45i7gir8f7p7vj0g9-bpftrace-0.16.0.drv'.,error: build of '/nix/store/afhmbqbf5q3rd9b45i7gir8f7p7vj0g9-bpftrace-0.16.0.drv', '/nix/store/mjwyx1afanfnypamvmh4d70497cs3iz6-oci-seccomp-bpf-hook-1.2.6.drv' failed
```

Also `linuxPackages.oci-seccomp-bpf-hook` seems to be no longer compatible with bcc. Is there maybe an upstream fix / new release for that?
