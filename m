From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libffi: test fails on riscv64 hardware
Date: Sat, 21 May 2022 14:43:16 +0000
Message-ID: <173590.c1133645712@nixpkgs.nixlore.dev>
In-Reply-To: <173590@nixpkgs.nixlore.dev>
References: <173590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173590#issuecomment-1133645712
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re-tested on qemu, and am seeing very similar failures:
```
$ nix build -f '<nixpkgs>' libffi --arg localSystem '{ system = "riscv64-linux"; }'
...
Running ../../testsuite/libffi.call/call.exp ...
FAIL: libffi.call/strlen.c -W -Wall -Wno-psabi -O0 execution test
FAIL: libffi.call/strlen.c -W -Wall -Wno-psabi -O2 execution test
FAIL: libffi.call/strlen2.c -W -Wall -Wno-psabi -O0 execution test
FAIL: libffi.call/strlen2.c -W -Wall -Wno-psabi -O2 execution test
FAIL: libffi.call/strlen3.c -W -Wall -Wno-psabi -O0 execution test
FAIL: libffi.call/strlen3.c -W -Wall -Wno-psabi -O2 execution test
FAIL: libffi.call/strlen4.c -W -Wall -Wno-psabi -O0 execution test
FAIL: libffi.call/strlen4.c -W -Wall -Wno-psabi -O2 execution test
```
