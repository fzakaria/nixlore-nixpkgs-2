From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `include-what-you-use` fails to find standard headers
Date: Tue, 13 Sep 2022 23:46:24 +0000
Message-ID: <189753.c1246062113@nixpkgs.nixlore.dev>
In-Reply-To: <189753@nixpkgs.nixlore.dev>
References: <189753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189753#issuecomment-1246062113
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

clang use a wrapper to feed stdheaders to the real binary. If I copy it and change clang path with include-what-you-use I get:
```shell
$ cp /nix/store/jf8g1nq6lrxa4s4m9y7cls33rp2s5lgp-clang-wrapper-11.1.0/bin/clang my_clang
$ # edit at the bottom
$ ./my_clang -c a.c

a.c should add these lines:

a.c should remove these lines:
- #include <stdio.h>  // lines 1-1

The full include-list for a.c:
---
```
I tried the same with c++ and it seem to need a bit more modification
