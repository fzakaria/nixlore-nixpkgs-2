From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binutils: 2.38 -> 2.39
Date: Thu, 11 Aug 2022 17:53:48 +0000
Message-ID: <185297.c1212300760@nixpkgs.nixlore.dev>
In-Reply-To: <185297@nixpkgs.nixlore.dev>
References: <185297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185297#issuecomment-1212300760
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] pkgsMusl.binutils: disabled `gprofng`
  - [x] ~`gprofng` needs `javac`: https://sourceware.org/PR29479~ (disabled `gprofng`)
  - [x] ~`gprofng` needs `musl` fixes: https://sourceware.org/PR29477~ (disabled `gprofng`)

`gprofng` fails to build on `musl`:
```
/nix/store/4k23hc0n15afv1nk951vh1c4c3f0yacz-bootstrap-tools/include-libc/sys/signal.h:1:2: warning: #warning redirecting incorrect #include <sys/signal.h> to <signal.h> [-Wcpp]
 #warning redirecting incorrect #include <sys/signal.h> to <signal.h>
  ^~~~~~~
In file included from dispatcher.c:30:0:
./../src/collector_module.h:78:13: error: duplicate member ‘pwrite’
   ssize_t (*pwrite64)();
             ^
```
