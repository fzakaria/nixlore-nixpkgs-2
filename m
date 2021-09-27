From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovim: 0.5.0 -> 0.5.1
Date: Mon, 27 Sep 2021 09:27:33 +0000
Message-ID: <139613.c927690086@nixpkgs.nixlore.dev>
In-Reply-To: <139613@nixpkgs.nixlore.dev>
References: <139613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139613#issuecomment-927690086
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building neovim with `doCheck = true` fails btw (this is not a regression, I get the same error on master):
```
[----------] Running tests from test/functional/core/fileio_spec.lua
[ RUN      ] fileio fsync() codepaths #8304: 33.83 ms OK
[ RUN      ] fileio backup #9709: 9.53 ms ERR
/build/source/runtime/lua/vim/shared.lua:423: s: expected string, got nil
stack traceback:
        /build/source/runtime/lua/vim/shared.lua:423: in function 'trim'
        test/functional/core/fileio_spec.lua:89: in function <test/functional/core/fileio_spec.lua:76>
        [C]: in function 'xpcall'
        ...-2021-08-12-busted-2.0.0-1/share/lua/5.1/busted/core.lua:178: in function 'safe'
        ...-2021-08-12-busted-2.0.0-1/share/lua/5.1/busted/init.lua:40: in function 'executor'
        ...-2021-08-12-busted-2.0.0-1/share/lua/5.1/busted/core.lua:312: in function <...-2021-08-12-busted-2.0.0-1/share/lua/5.1/busted/core.lua:312>
        [C]: in function 'xpcall'
        ...-2021-08-12-busted-2.0.0-1/share/lua/5.1/busted/core.lua:178: in function 'safe'
        ...-2021-08-12-busted-2.0.0-1/share/lua/5.1/busted/core.lua:312: in function 'execute'
        ...2021-08-12-busted-2.0.0-1/share/lua/5.1/busted/block.lua:155: in function 'execute'
        ...
        ...2021-08-12-busted-2.0.0-1/share/lua/5.1/busted/block.lua:155: in function 'execute'
        ...-2021-08-12-busted-2.0.0-1/share/lua/5.1/busted/init.lua:7: in function 'executor'
        ...-2021-08-12-busted-2.0.0-1/share/lua/5.1/busted/core.lua:312: in function <...-2021-08-12-busted-2.0.0-1/share/lua/5.1/busted/core.lua:312>
        [C]: in function 'xpcall'
        ...-2021-08-12-busted-2.0.0-1/share/lua/5.1/busted/core.lua:178: in function 'safe'
        ...-2021-08-12-busted-2.0.0-1/share/lua/5.1/busted/core.lua:312: in function 'execute'
        ...21-08-12-busted-2.0.0-1/share/lua/5.1/busted/execute.lua:58: in function 'execute'
        ...021-08-12-busted-2.0.0-1/share/lua/5.1/busted/runner.lua:197: in function <...021-08-12-busted-2.0.0-1/share/lua/5.1/busted/runner.lua:11>
        ...d-2.0.0-1/busted-2.0.0-1-rocks/busted/2.0.0-1/bin/busted:3: in main chunk
        [C]: at 0x00406310

stack traceback:
        /build/source/runtime/lua/vim/shared.lua:561: in function 'validate'
        /build/source/runtime/lua/vim/shared.lua:423: in function 'trim'
        test/functional/core/fileio_spec.lua:89: in function <test/functional/core/fileio_spec.lua:76>

[ RUN      ] fileio backup with full path #11214: 9.51 ms ERR
/build/source/runtime/lua/vim/shared.lua:423: s: expected string, got nil
stack traceback:
        /build/source/runtime/lua/vim/shared.lua:423: in function 'trim'
        test/functional/core/fileio_spec.lua:109: in function <test/functional/core/fileio_spec.lua:95>
        [C]: in function 'xpcall'
        ...-2021-08-12-busted-2.0.0-1/share/lua/5.1/busted/core.lua:178: in function 'safe'
        ...-2021-08-12-busted-2.0.0-1/share/lua/5.1/busted/init.lua:40: in function 'executor'
        ...-2021-08-12-busted-2.0.0-1/share/lua/5.1/busted/core.lua:312: in function <...-2021-08-12-busted-2.0.0-1/share/lua/5.1/busted/core.lua:312>
        [C]: in function 'xpcall'
        ...-2021-08-12-busted-2.0.0-1/share/lua/5.1/busted/core.lua:178: in function 'safe'
        ...-2021-08-12-busted-2.0.0-1/share/lua/5.1/busted/core.lua:312: in function 'execute'
        ...2021-08-12-busted-2.0.0-1/share/lua/5.1/busted/block.lua:155: in function 'execute'
        ...
        ...2021-08-12-busted-2.0.0-1/share/lua/5.1/busted/block.lua:155: in function 'execute'
        ...-2021-08-12-busted-2.0.0-1/share/lua/5.1/busted/init.lua:7: in function 'executor'
        ...-2021-08-12-busted-2.0.0-1/share/lua/5.1/busted/core.lua:312: in function <...-2021-08-12-busted-2.0.0-1/share/lua/5.1/busted/core.lua:312>
        [C]: in function 'xpcall'
        ...-2021-08-12-busted-2.0.0-1/share/lua/5.1/busted/core.lua:178: in function 'safe'
        ...-2021-08-12-busted-2.0.0-1/share/lua/5.1/busted/core.lua:312: in function 'execute'
        ...21-08-12-busted-2.0.0-1/share/lua/5.1/busted/execute.lua:58: in function 'execute'
        ...021-08-12-busted-2.0.0-1/share/lua/5.1/busted/runner.lua:197: in function <...021-08-12-busted-2.0.0-1/share/lua/5.1/busted/runner.lua:11>
        ...d-2.0.0-1/busted-2.0.0-1-rocks/busted/2.0.0-1/bin/busted:3: in main chunk
        [C]: at 0x00406310

stack traceback:
        /build/source/runtime/lua/vim/shared.lua:561: in function 'validate'
        /build/source/runtime/lua/vim/shared.lua:423: in function 'trim'
        test/functional/core/fileio_spec.lua:109: in function <test/functional/core/fileio_spec.lua:95>
```
And then the tests hang after `sysinit fixed hang issue with -D (#12647): 23.03 ms OK` (again, same issue on master already).
