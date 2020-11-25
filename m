From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chicken: fix cross-compilation
Date: Wed, 25 Nov 2020 07:07:02 +0000
Message-ID: <104775.c733512039@nixpkgs.nixlore.dev>
In-Reply-To: <104775@nixpkgs.nixlore.dev>
References: <104775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104775#issuecomment-733512039
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~@r-burns I can't replicate that. Could you try again?~

EDIT: 
```
x86_64-unknown-linux-gnu-gcc  -shared -Wl,-soname,libchicken.so.11 \
  -o libchicken.so library.o eval.o read-syntax.o repl.o data-structures.o pathname.o port.o file.o extras.o lolevel.o tcp.o srfi-4.o continuation.o posixunix.o internal.o irregex.o scheduler.o debugger-client.o profiler.o stub.o expand.o modules.o chicken-syntax.o chicken-ffi-syntax.o build-version.o runtime.o -lm -ldl
/nix/store/p3kn26g5nhmx6spn37ar3mn0xjbzks3g-binutils-2.31.1/bin/ld: cannot find crti.o: No such file or directory
collect2: error: ld returned 1 exit status
make: *** [rules.make:190: libchicken.so] Error 1
builder for '/nix/store/ymlyvk9b4zpyp3v8gc7g0gqilv2wpg8q-chicken-5.2.0.drv' failed with exit code 2
error: build of '/nix/store/ymlyvk9b4zpyp3v8gc7g0gqilv2wpg8q-chicken-5.2.0.drv' on 'ssh://nix-linuxkit' failed: builder for '/nix/store/ymlyvk9b4zpyp3v8gc7g0gqilv2wpg8q-chicken-5.2.0.drv' failed with exit code 2
builder for '/nix/store/ymlyvk9b4zpyp3v8gc7g0gqilv2wpg8q-chicken-5.2.0.drv' failed with exit code 1
cannot build derivation '/nix/store/vjwxd2qxl2d7cxwb2kla8s9zcs394sfq-chicken-5.2.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/vjwxd2qxl2d7cxwb2kla8s9zcs394sfq-chicken-5.2.0.drv' failed
```
