From: "Strum355" <Strum355@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go test broken, cannot find crt1.o and crti.o
Date: Tue, 16 May 2023 15:56:44 +0000
Message-ID: <115205.c1549942458@nixpkgs.nixlore.dev>
In-Reply-To: <115205@nixpkgs.nixlore.dev>
References: <115205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115205#issuecomment-1549942458
X-GitHub-Login: Strum355
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ive only investigated a small bit further, but have ultimately worked around it by using https://github.com/uber/hermetic_cc_toolchain for cgo compilation instead of relying on the "host" CC compiler via bazel.
Nevertheless, some extra info on the issue, I noticed i can pass `NIX_DEBUG=7` to the `linux-sandbox` invocation above to get more info. Heres the linker command that is ran:
```
/nix/store/f4qnwzv6y0nq8lix33jr5ykkyybs6fxf-binutils-2.40/bin/ld
    -dynamic-linker
    /nix/store/1n2l5law9g3b77hcfyp50vrhhssbrj5g-glibc-2.37-8/lib/ld-linux-x86-64.so.2
    -plugin
    /nix/store/aafdki1nf49k5vxq6gx2yabiybk2bjmw-gcc-12.2.0/libexec/gcc/x86_64-unknown-linux-gnu/12.2.0/liblto_plugin.so
    -plugin-opt=/nix/store/aafdki1nf49k5vxq6gx2yabiybk2bjmw-gcc-12.2.0/libexec/gcc/x86_64-unknown-linux-gnu/12.2.0/lto-wrapper
    -plugin-opt=-fresolution=/tmp/nix-shell.C5ecg3/ccrUqxc8.res
    -plugin-opt=-pass-through=-lgcc
    -plugin-opt=-pass-through=-lgcc_s
    -plugin-opt=-pass-through=-lpthread
    -plugin-opt=-pass-through=-lc
    -plugin-opt=-pass-through=-lgcc
    -plugin-opt=-pass-through=-lgcc_s
    --eh-frame-hdr
    -m
    elf_x86_64
    -dynamic-linker
    /nix/store/1n2l5law9g3b77hcfyp50vrhhssbrj5g-glibc-2.37-8/lib64/ld-linux-x86-64.so.2
    -o
    /tmp/nix-shell.C5ecg3/rules_go_work-3052481309/cgo/github.com/mattn/go-sqlite3/_cgo_.o
    crt1.o
    crti.o
    /nix/store/aafdki1nf49k5vxq6gx2yabiybk2bjmw-gcc-12.2.0/lib/gcc/x86_64-unknown-linux-gnu/12.2.0/crtbegin.o
    -L/usr/bin
    -L/nix/store/nlgyw2fv0cm8rkz8qm1jyw78vyif1bl9-gcc-wrapper-12.2.0/bin
    -L/nix/store/aafdki1nf49k5vxq6gx2yabiybk2bjmw-gcc-12.2.0/lib/gcc/x86_64-unknown-linux-gnu/12.2.0
    -L/nix/store/aafdki1nf49k5vxq6gx2yabiybk2bjmw-gcc-12.2.0/lib/gcc/x86_64-unknown-linux-gnu/12.2.0/../../../../lib64
    -L/nix/store/aafdki1nf49k5vxq6gx2yabiybk2bjmw-gcc-12.2.0/lib/gcc/x86_64-unknown-linux-gnu/12.2.0/../../..
    /tmp/nix-shell.C5ecg3/rules_go_work-3052481309/cgo/github.com/mattn/go-sqlite3/_cgo_main.o
    /tmp/nix-shell.C5ecg3/rules_go_work-3052481309/cgo/github.com/mattn/go-sqlite3/_x0.o
    /tmp/nix-shell.C5ecg3/rules_go_work-3052481309/cgo/github.com/mattn/go-sqlite3/_x1.o
    /tmp/nix-shell.C5ecg3/rules_go_work-3052481309/cgo/github.com/mattn/go-sqlite3/_x2.o
    /tmp/nix-shell.C5ecg3/rules_go_work-3052481309/cgo/github.com/mattn/go-sqlite3/_x3.o
    /tmp/nix-shell.C5ecg3/rules_go_work-3052481309/cgo/github.com/mattn/go-sqlite3/_x4.o
    /tmp/nix-shell.C5ecg3/rules_go_work-3052481309/cgo/github.com/mattn/go-sqlite3/_x5.o
    /tmp/nix-shell.C5ecg3/rules_go_work-3052481309/cgo/github.com/mattn/go-sqlite3/_x6.o
    /tmp/nix-shell.C5ecg3/rules_go_work-3052481309/cgo/github.com/mattn/go-sqlite3/_x7.o
    /tmp/nix-shell.C5ecg3/rules_go_work-3052481309/cgo/github.com/mattn/go-sqlite3/_x8.o
    /tmp/nix-shell.C5ecg3/rules_go_work-3052481309/cgo/github.com/mattn/go-sqlite3/_x9.o
    /tmp/nix-shell.C5ecg3/rules_go_work-3052481309/cgo/github.com/mattn/go-sqlite3/_x10.o
    /tmp/nix-shell.C5ecg3/rules_go_work-3052481309/cgo/github.com/mattn/go-sqlite3/_x11.o
    -no-as-needed
    -z
    relro
    -z
    now
    -lm
    -ldl
    -lgcc
    --push-state
    --as-needed
    -lgcc_s
    --pop-state
    -lpthread
    -lc
    -lgcc
    --push-state
    --as-needed
    -lgcc_s
    --pop-state
    /nix/store/aafdki1nf49k5vxq6gx2yabiybk2bjmw-gcc-12.2.0/lib/gcc/x86_64-unknown-linux-gnu/12.2.0/crtend.o
    crtn.o
    -L/nix/store/1n2l5law9g3b77hcfyp50vrhhssbrj5g-glibc-2.37-8/lib
    -rpath
    /nix/store/1n2l5law9g3b77hcfyp50vrhhssbrj5g-glibc-2.37-8/lib
```

Of note, `/nix/store/1n2l5law9g3b77hcfyp50vrhhssbrj5g-glibc-2.37-8/lib` which is in the search path contains `crt{1,i}.o`, yet we still get the "No such file or directory", not sure why. This is probably as much as Ill look into it though, given the workaround with using zig-cc
