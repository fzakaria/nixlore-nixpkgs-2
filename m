From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fbc: init at 1.09.0 & 1.06-darwin-wip20160505
Date: Sun, 26 Jun 2022 20:23:29 +0000
Message-ID: <178442.c1166635982@nixpkgs.nixlore.dev>
In-Reply-To: <178442@nixpkgs.nixlore.dev>
References: <178442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178442#issuecomment-1166635982
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is gonna take abit more work still. I remembered that most tests don't get run in the `checkPhase`, so I tried to look into why I'm skipping the other test sets.

`unit-tests` compiles and starts executing (checkFlag `"UNITTEST_RUN_ARGS=--verbose"` can be used to enable output), but eventually just freezes on:

```console
  fbc_tests.udt_wstring_.midstmt
    ascii
```

It's still doing something according to htop, but I've been waiting for quite awhile without any more changes. Not sure what's happening there, maybe I'm just too impatient.

`log-tests` mostly works, but finishes with 3 failures that don't happen on upstream CI:

```console
FAILED LOG - for log-tests -lang fb
./cpp/derived.log:cpp/derived.bmk : RESULT=FAILED
./cpp/call2.log:cpp/call2.bmk : RESULT=FAILED
./cpp/class.log:cpp/class.bmk : RESULT=FAILED
```

[cpp/derived.log](https://github.com/NixOS/nixpkgs/files/8987345/derived.log)
[cpp/call2.log](https://github.com/NixOS/nixpkgs/files/8987346/call2.log)
[cpp/class.log](https://github.com/NixOS/nixpkgs/files/8987347/class.log)


`cpp/derived` is the only one I started looking into so far. Here is the fbc invocation from the log, repeated with the verbose flag for more details:

```console
[nix-shell:/dev/shm]$ fbc -g /tmp/nix-build-fbc-1.09.0.drv-0/source/tests/cpp/derived-fbc.o /tmp/nix-build-fbc-1.09.0.drv-0/source/tests/cpp/derived-cpp.o -x derived-fbc -v
FreeBASIC Compiler - Version 1.09.0 (2022-06-26), built for linux-x86_64 (64bit)
Copyright (C) 2004-2021 The FreeBASIC development team.
target:       linux-x86_64, x86-64, 64bit
backend:      gcc
linking:      ld -m elf_x86_64 -o "derived-fbc" -dynamic-linker /lib64/ld-linux-x86-64.so.2 -T "/nix/store/gnwwhv4i9k3bnc9jpz911cmd2a25nvrs-j7jv8fppd7glnx56r5nv33nsbfdhhnc9-fbc-1.09.0/bin/../lib/freebasic/linux-x86_64/fbextra.x" -L "/nix/store/gnwwhv4i9k3bnc9jpz911cmd2a25nvrs-j7jv8fppd7glnx56r5nv33nsbfdhhnc9-fbc-1.09.0/bin/../lib/freebasic/linux-x86_64" -L "." -L "/nix/store/d7q0qfm12hb59wj63wyjs0hrdhmmapfz-gcc-11.3.0/lib/gcc/x86_64-unknown-linux-gnu/11.3.0" "/nix/store/lyl6nysc3i3aqhj6shizjgj0ibnf1pvg-glibc-2.34-210/lib/crt1.o" "/nix/store/lyl6nysc3i3aqhj6shizjgj0ibnf1pvg-glibc-2.34-210/lib/crti.o" "/nix/store/d7q0qfm12hb59wj63wyjs0hrdhmmapfz-gcc-11.3.0/lib/gcc/x86_64-unknown-linux-gnu/11.3.0/crtbegin.o" "/nix/store/gnwwhv4i9k3bnc9jpz911cmd2a25nvrs-j7jv8fppd7glnx56r5nv33nsbfdhhnc9-fbc-1.09.0/bin/../lib/freebasic/linux-x86_64/fbrt0.o" "/tmp/nix-build-fbc-1.09.0.drv-0/source/tests/cpp/derived-fbc.o" "/tmp/nix-build-fbc-1.09.0.drv-0/source/tests/cpp/derived-cpp.o" "-(" -lstdc++ -lfb -lncurses -lm -ldl -lpthread -lgcc -lgcc_eh -lc "-)" "/nix/store/d7q0qfm12hb59wj63wyjs0hrdhmmapfz-gcc-11.3.0/lib/gcc/x86_64-unknown-linux-gnu/11.3.0/crtend.o" "/nix/store/lyl6nysc3i3aqhj6shizjgj0ibnf1pvg-glibc-2.34-210/lib/crtn.o" 
/nix/store/2b99rpx8zwdjjqkrvk7kqgn9mxhiidjy-binutils-2.38/bin/ld: cannot find -lstdc++: No such file or directory
linking failed: 'ld' terminated with exit code 1
```

- I think `-dynamic-linker /lib64/ld-linux-x86-64.so.2` could be a problem? In a derivation that might get patched at the end of the build anyway but for interactive usage it's not great.
- The compiler seems to need `${gcc-unwrapped.lib}/lib` / `${stdenv.cc.cc}/lib` (or whatever gave the unwrapped one of the stdenv) added *somewhere* to link `-lstdc++` properly. The required linker flag could be added manually with `-Wl` but that is gonna be hackier than figuring out where the linker flags come from & how to add the required one.
- Seeing `2022-06-26` in there makes me sad, I really wanna patch such build dates away…
