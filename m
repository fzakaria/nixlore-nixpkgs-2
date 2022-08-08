From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildCrystalPackage doesn't link amber properly
Date: Mon, 08 Aug 2022 23:42:08 +0000
Message-ID: <185740.c1208730784@nixpkgs.nixlore.dev>
In-Reply-To: <185740@nixpkgs.nixlore.dev>
References: <185740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185740#issuecomment-1208730784
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(I'm trying to do some debugging of that, so will leave any info I find)

The actual failing ld call:
```
"/nix/store/ag2bpk0lzjvj409znklrz5krkpc5imzs-gcc-wrapper-11.3.0/bin/ld"
"-plugin" "/nix/store/as1xzrm2921pnxx4jvxj39jn4v88wdy1-gcc-11.3.0/libexec/gcc/x86_64-unknown-linux-gnu/11.3.0/liblto_plugin.so"
"-plugin-opt=/nix/store/as1xzrm2921pnxx4jvxj39jn4v88wdy1-gcc-11.3.0/libexec/gcc/x86_64-unknown-linux-gnu/11.3.0/lto-wrapper"
"-plugin-opt=-fresolution=/build/ccQ8THnX.res"
"-plugin-opt=-pass-through=-lgcc"
"-plugin-opt=-pass-through=-lgcc_s"
"-plugin-opt=-pass-through=-lc"
"-plugin-opt=-pass-through=-lgcc"
"-plugin-opt=-pass-through=-lgcc_s"
"--eh-frame-hdr"
"-m"
"elf_x86_64"
"-export-dynamic"
"-dynamic-linker"
"/nix/store/scd5n7xsn0hh0lvhhnycr9gx0h8xfzsl-glibc-2.34-210/lib64/ld-linux-x86-64.so.2"
"-o" "/homeless-shelter/.cache/crystal/build-source-lib-teeplate-src-lib-file_tree-macros-directory.cr/macro_run"
"/nix/store/scd5n7xsn0hh0lvhhnycr9gx0h8xfzsl-glibc-2.34-210/lib/crt1.o"
"/nix/store/scd5n7xsn0hh0lvhhnycr9gx0h8xfzsl-glibc-2.34-210/lib/crti.o"
"/nix/store/as1xzrm2921pnxx4jvxj39jn4v88wdy1-gcc-11.3.0/lib/gcc/x86_64-unknown-linux-gnu/11.3.0/crtbegin.o"
"-L/nix/store/nd5z24qwvx7nhfzjp64zi1pw1mp2jz2g-boehm-gc-8.0.6/lib"
"-L/nix/store/ss92csq9n6g9l8fxbcf6yg1gl68vpszx-libatomic_ops-7.6.12/lib"
"-L/nix/store/l4sxd7mkm9408s8g46alkr1byrw051qq-pcre-8.45/lib"
"-L/nix/store/imjp18n6z4r0k6h4w7ckrzkvf3jrhr6k-libevent-2.1.12/lib"
"-L/nix/store/ml01aw3q1zvs0ncrliv34apl11f0lsx3-libyaml-0.2.5/lib"
"-L/nix/store/q7k32ydcqlram7f0l6b1y2c4cs07765y-zlib-1.2.12/lib"
"-L/nix/store/kjg23ai2wb6p3sqpfkdd3xina8ci927z-libxml2-2.9.14/lib"
"-L/nix/store/nwf2y0nc48ybim56308cr5ccvwkabcqc-openssl-1.1.1q/lib"
"-L/nix/store/55x9vyjbplnkrc0b2f060jqzdwqd13n4-sqlite-3.38.5/lib"
"-L/nix/store/scd5n7xsn0hh0lvhhnycr9gx0h8xfzsl-glibc-2.34-210/lib"
"-L/nix/store/j132k1ncfn6gjfd2f5s1gz37170rch4h-gcc-11.3.0-lib/lib"
"-L/nix/store/scd5n7xsn0hh0lvhhnycr9gx0h8xfzsl-glibc-2.34-210/lib"
"-L/nix/store/j132k1ncfn6gjfd2f5s1gz37170rch4h-gcc-11.3.0-lib/lib"
"-L/nix/store/ag2bpk0lzjvj409znklrz5krkpc5imzs-gcc-wrapper-11.3.0/bin"
"-L/nix/store/as1xzrm2921pnxx4jvxj39jn4v88wdy1-gcc-11.3.0/lib/gcc/x86_64-unknown-linux-gnu/11.3.0"
"-L/nix/store/as1xzrm2921pnxx4jvxj39jn4v88wdy1-gcc-11.3.0/lib/gcc/x86_64-unknown-linux-gnu/11.3.0/../../../../lib64"
"-L/nix/store/as1xzrm2921pnxx4jvxj39jn4v88wdy1-gcc-11.3.0/lib/gcc/x86_64-unknown-linux-gnu/11.3.0/../../.."
"-dynamic-linker=/nix/store/scd5n7xsn0hh0lvhhnycr9gx0h8xfzsl-glibc-2.34-210/lib/ld-linux-x86-64.so.2"
"_main.o"
"-lpcre"
"-lm"
"-lgc"
"-lpthread"
"-levent"
"-lrt"
"-ldl"
"-rpath"
"/nix/store/bcs4r1a16mcj5zirfl9idzk2agi727m3-amber-1.2.2/lib64"
"-rpath"
"/nix/store/bcs4r1a16mcj5zirfl9idzk2agi727m3-amber-1.2.2/lib"
"-lgcc"
"--push-state"
"--as-needed"
"-lgcc_s"
"--pop-state"
"-lc"
"-lgcc"
"--push-state"
"--as-needed"
"-lgcc_s"
"--pop-state"
"/nix/store/as1xzrm2921pnxx4jvxj39jn4v88wdy1-gcc-11.3.0/lib/gcc/x86_64-unknown-linux-gnu/11.3.0/crtend.o"
"/nix/store/scd5n7xsn0hh0lvhhnycr9gx0h8xfzsl-glibc-2.34-210/lib/crtn.o"
```
