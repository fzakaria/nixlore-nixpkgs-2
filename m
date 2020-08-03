From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccl: 1.11.5 -> 1.12
Date: Mon, 03 Aug 2020 09:54:23 +0000
Message-ID: <94586.c667929109@nixpkgs.nixlore.dev>
In-Reply-To: <94586@nixpkgs.nixlore.dev>
References: <94586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94586#issuecomment-667929109
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failed on darwin:
```
builder for '/nix/store/lmrfsczs53s7j2xkl4pykvlg5ml5fwlx-ccl-1.12.drv' failed with exit code 2; last 10 log lines:
  make: Leaving directory '/private/var/folders/wf/qxrs82v946n91pb5s71n3dy80000gp/T/nix-build-ccl-1.12.drv-0/ccl/lisp-kernel/darwinx8664'
  make: Entering directory '/private/var/folders/wf/qxrs82v946n91pb5s71n3dy80000gp/T/nix-build-ccl-1.12.drv-0/ccl/lisp-kernel/darwinx8664'
  m4 -DDARWIN -DX86 -DX8664 -DTCR_IN_GPR -I../ ../x86-spjump64.s | as -arch x86_64 -g -Q -o x86-spjump64.o
  m4 -DDARWIN -DX86 -DX8664 -DTCR_IN_GPR -I../ ../x86-spentry64.s | as -arch x86_64 -g -Q -o x86-spentry64.o
  m4 -DDARWIN -DX86 -DX8664 -DTCR_IN_GPR -I../ ../x86-subprims64.s | as -arch x86_64 -g -Q -o x86-subprims64.o
  m4 -DDARWIN -DX86 -DX8664 -DTCR_IN_GPR -I../ ../imports.s | as -arch x86_64 -g -Q -o imports.o
  /usr/sbin/dtrace -h -s ../probes.d
  make: /usr/sbin/dtrace: Operation not permitted
  make: *** [Makefile:97: probes.h] Error 127
  make: Leaving directory '/private/var/folders/wf/qxrs82v946n91pb5s71n3dy80000gp/T/nix-build-ccl-1.12.drv-0/ccl/lisp-kernel/darwinx8664'
cannot build derivation '/nix/store/z9cdk9nh51vvzbb7j53yli4iq3mxnf7n-env.drv': 1 dependencies couldn't be built
```
