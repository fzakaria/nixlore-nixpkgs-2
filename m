From: "pmahoney" <pmahoney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koka: 2.3.6 -> 2.3.8
Date: Mon, 17 Jan 2022 05:11:43 +0000
Message-ID: <155184.c1014148409@nixpkgs.nixlore.dev>
In-Reply-To: <155184@nixpkgs.nixlore.dev>
References: <155184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155184#issuecomment-1014148409
X-GitHub-Login: pmahoney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a fix for Darwin.  I don't propose merging this without seeing what upstream has to say.

Question: why is kklib split off like this?  Since I had to patch the source of kklib (the vendored mimalloc actually), I also need that patched source available to koka, otherwise compilation (I tested the repl) fails with the same error as building kklib did initially. Is there a better way to accomplish this?  (This question may be moot if upstream incorporates a fix)

For posterity, the original error on darwin is this:
```
[ 93%] Building C object CMakeFiles/kklib.dir/mimalloc/src/static.c.o
In file included from /private/var/folders/_f/1jc4jcf55lxf7jzc702mz52m0000gn/T/nix-build-kklib-2.3.8.drv-1/kklib/mimalloc/src/static.c:24:
In file included from /private/var/folders/_f/1jc4jcf55lxf7jzc702mz52m0000gn/T/nix-build-kklib-2.3.8.drv-1/kklib/mimalloc/src/random.c:198:
/nix/store/8xkv6d53n2hznyvf1vsyknqz4awj77i7-Libsystem-1238.60.2/include/CommonCrypto/CommonRandom.h:35:9: error: unknown type name 'CCCryptorStatus'
typedef CCCryptorStatus CCRNGStatus;
        ^
1 error generated.
make[2]: *** [CMakeFiles/kklib.dir/build.make:272: CMakeFiles/kklib.dir/mimalloc/src/static.c.o] Error 1
```

Looks like including just `CommonRandom.h` misses the definition of CCCryptorStatus, which is in `CommonCryptoError.h`.
