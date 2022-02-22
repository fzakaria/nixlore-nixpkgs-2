From: "jmgilman" <jmgilman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin: codesign_allocate not found
Date: Tue, 22 Feb 2022 01:52:53 +0000
Message-ID: <148189.c1047351940@nixpkgs.nixlore.dev>
In-Reply-To: <148189@nixpkgs.nixlore.dev>
References: <148189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148189#issuecomment-1047351940
X-GitHub-Login: jmgilman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very (very) novice Nix user who was just trying to learn through the Nix Pills series but I ended up running into this exact error when trying to build the sample C program included in [Pill #7](https://nixos.org/guides/nix-pills/working-derivation.html).
```
error: builder for '/nix/store/r3xdz1s0jkrlvabi3q2j9a0lrjliwk1i-simple.drv' failed with exit code 1;
       last 10 log lines:
       > /nix/store/9sll05wmn9b05f0pm1pwfmmq92fg0syh-simple.c: In function 'main':
       > /nix/store/9sll05wmn9b05f0pm1pwfmmq92fg0syh-simple.c:2:3: warning: implicit declaration of function 'puts' [-Wimplicit-function-declaration]
       >     2 |   puts("Simple!");
       >       |   ^~~~
       > /nix/store/9sll05wmn9b05f0pm1pwfmmq92fg0syh-simple.c:1:1: note: include '<stdio.h>' or provide a declaration of 'puts'
       >   +++ |+#include <stdio.h>
       >     1 | void main() {
       > libc++abi: terminating with uncaught exception of type std::runtime_error: Failed to spawn codesign_allocate: No such file or directory
       > /nix/store/7000rh8ksvy4g3fcn563l0pad883iqdq-post-link-sign-hook: line 2: 33532 Abort trap: 6           CODESIGN_ALLOCATE=codesign_allocate /nix/store/cvbl5h2kvznizbc668rirn2q377jlw41-sigtool-0.1.2/bin/codesign -f -s - "$linkerOutput"
       > collect2: error: ld returned 134 exit status
       For full logs, run 'nix log /nix/store/r3xdz1s0jkrlvabi3q2j9a0lrjliwk1i-simple.drv'.
```
