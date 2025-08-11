From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `pkgsCross.aarch64-multiplatform.neovim`
Date: Mon, 11 Aug 2025 17:10:36 +0000
Message-ID: <216079.c3175971453@nixpkgs.nixlore.dev>
In-Reply-To: <216079@nixpkgs.nixlore.dev>
References: <216079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216079#issuecomment-3175971453
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I experience a different issue nowadays, with `pkgsCross.armv7l-hf-multiplatform.neovim-unwrapped`:

```log
-- Using NVIM_VERSION: v0.11.3
[  4%] Building C object src/nvim/CMakeFiles/nlua0.dir/__/mpack/rpc.c.o
[  4%] Built target update_version_stamp
[  4%] Building C object src/nvim/CMakeFiles/nlua0.dir/__/nlua0.c.o
[  4%] Linking C shared module ../../lib/libnlua0.so
[  4%] Built target nlua0
[  4%] Generating auto/ui_events_call.generated.h, auto/ui_events_remote.generated.h, ../../ui_metadata.mpack, auto/ui_events_client.generated.h
[  4%] Generating ../../cmake.config/auto/versiondef.h
[  4%] Generating auto/api/command.c.generated.h, ../../include/api/command.h.generated.h
[  4%] Generating auto/api/autocmd.c.generated.h, ../../include/api/autocmd.h.generated.h
[  4%] Generating auto/api/deprecated.c.generated.h, ../../include/api/deprecated.h.generated.h
[  4%] Generating auto/api/buffer.c.generated.h, ../../include/api/buffer.h.generated.h
/nix/store/3rr99ghd1dl9ll51vhh4n54b4fcj8979-luajit-2.1.1741730670/bin/luajit: error loading module 'nlua0' from file '/build/source/build/lib/libnlua0.so':
        /build/source/build/lib/libnlua0.so: wrong ELF class: ELFCLASS32
stack traceback:
        [C]: at 0x00473d20
        [C]: in function 'require'
        /build/source/src/gen/preload_nlua.lua:14: in main chunk
        [C]: at 0x004063b0
make[2]: *** [src/nvim/CMakeFiles/nvim_bin.dir/build.make:4711: src/nvim/auto/ui_events_call.generated.h] Error 1
make[2]: *** Waiting for unfinished jobs....
/nix/store/3rr99ghd1dl9ll51vhh4n54b4fcj8979-luajit-2.1.1741730670/bin/luajit: error loading module 'nlua0' from file '/build/source/build/lib/libnlua0.so':
        /build/source/build/lib/libnlua0.so: wrong ELF class: ELFCLASS32
stack traceback:
        [C]: at 0x00473d20
        [C]: in function 'require'
        /build/source/src/gen/preload_nlua.lua:14: in main chunk
        [C]: at 0x004063b0
make[2]: *** [src/nvim/CMakeFiles/nvim_bin.dir/build.make:115: src/nvim/auto/api/deprecated.c.generated.h] Error 1
/nix/store/3rr99ghd1dl9ll51vhh4n54b4fcj8979-luajit-2.1.1741730670/bin/luajit: error loading module 'nlua0' from file '/build/source/build/lib/libnlua0.so':
        /build/source/build/lib/libnlua0.so: wrong ELF class: ELFCLASS32
stack traceback:
        [C]: at 0x00473d20
        [C]: in function 'require'
        /build/source/src/gen/preload_nlua.lua:14: in main chunk
        [C]: at 0x004063b0
/nix/store/3rr99ghd1dl9ll51vhh4n54b4fcj8979-luajit-2.1.1741730670/bin/luajit: error loading module 'nlua0' from file '/build/source/build/lib/libnlua0.so':
        /build/source/build/lib/libnlua0.so: wrong ELF class: ELFCLASS32
stack traceback:
        [C]: at 0x00473d20
        [C]: in function 'require'
        /build/source/src/gen/preload_nlua.lua:14: in main chunk
        [C]: at 0x004063b0
make[2]: *** [src/nvim/CMakeFiles/nvim_bin.dir/build.make:91: src/nvim/auto/api/buffer.c.generated.h] Error 1
make[2]: *** [src/nvim/CMakeFiles/nvim_bin.dir/build.make:79: src/nvim/auto/api/autocmd.c.generated.h] Error 1
/nix/store/3rr99ghd1dl9ll51vhh4n54b4fcj8979-luajit-2.1.1741730670/bin/luajit: error loading module 'nlua0' from file '/build/source/build/lib/libnlua0.so':
        /build/source/build/lib/libnlua0.so: wrong ELF class: ELFCLASS32
stack traceback:
        [C]: at 0x00473d20
        [C]: in function 'require'
        /build/source/src/gen/preload_nlua.lua:14: in main chunk
        [C]: at 0x004063b0
make[2]: *** [src/nvim/CMakeFiles/nvim_bin.dir/build.make:103: src/nvim/auto/api/command.c.generated.h] Error 1
make[1]: *** [CMakeFiles/Makefile2:804: src/nvim/CMakeFiles/nvim_bin.dir/all] Error 2
make: *** [Makefile:156: all] Error 2
```
