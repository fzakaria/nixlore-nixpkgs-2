From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koka: init at 2.1.1
Date: Sat, 27 Mar 2021 00:41:12 +0000
Message-ID: <117447.c808605755@nixpkgs.nixlore.dev>
In-Reply-To: <117447@nixpkgs.nixlore.dev>
References: <117447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117447#issuecomment-808605755
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> yes koka is at that stage where the REPL generates C, compiles and executes it…

I only tested it with binfmt and after waiting a few seconds it showed me 2. 

```
compile: /nix/store/f68vrp2q5hyrj6n7fph4aji5z7jswwzw-koka-2.1.1-aarch64-unknown-linux-gnu/share/koka/v2.1.1/lib/std/core.kk                                                   compile: /nix/store/f68vrp2q5hyrj6n7fph4aji5z7jswwzw-koka-2.1.1-aarch64-unknown-linux-gnu/share/koka/v2.1.1/lib/std/core/types.kk                                             check  : std/core/types
compile: /nix/store/f68vrp2q5hyrj6n7fph4aji5z7jswwzw-koka-2.1.1-aarch64-unknown-linux-gnu/share/koka/v2.1.1/lib/std/core/hnd.kk
check  : std/core/hnd
check  : std/core

> 1+1
check  : interactive
check  : interactive
cmake  : kklib from: /nix/store/f68vrp2q5hyrj6n7fph4aji5z7jswwzw-koka-2.1.1-aarch64-unknown-linux-gnu/share/koka/v2.1.1/kklib
-- The C compiler identification is GNU 10.2.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /usr/bin/cc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Configuring done
-- Generating done
-- Build files have been written to: /home/hotpi/src/nixpkgs4/out/v2.1.1/cc-debug/kklib
Scanning dependencies of target kklib
[  7%] Building C object CMakeFiles/kklib.dir/src/bits.c.o
[ 14%] Building C object CMakeFiles/kklib.dir/src/box.c.o
[ 21%] Building C object CMakeFiles/kklib.dir/src/bytes.c.o
[ 28%] Building C object CMakeFiles/kklib.dir/src/init.c.o
[ 35%] Building C object CMakeFiles/kklib.dir/src/integer.c.o
[ 42%] Building C object CMakeFiles/kklib.dir/src/os.c.o
[ 50%] Building C object CMakeFiles/kklib.dir/src/process.c.o
[ 57%] Building C object CMakeFiles/kklib.dir/src/random.c.o
[ 64%] Building C object CMakeFiles/kklib.dir/src/refcount.c.o
[ 71%] Building C object CMakeFiles/kklib.dir/src/ref.c.o
[ 78%] Building C object CMakeFiles/kklib.dir/src/string.c.o
[ 85%] Building C object CMakeFiles/kklib.dir/src/time.c.o
[ 92%] Building C object CMakeFiles/kklib.dir/mimalloc/src/static.c.o
[100%] Linking C static library libkklib.a
[100%] Built target kklib
linking: interactive
created: out/v2.1.1/cc-debug/interactive
```

The resulting binaries in $PWD/out are x86-out though. This could be the cause of binfmt though.
