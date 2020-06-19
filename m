From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] json-c: 0.13.1 -> 0.14
Date: Fri, 19 Jun 2020 10:49:06 +0000
Message-ID: <90883.c646569952@nixpkgs.nixlore.dev>
In-Reply-To: <90883@nixpkgs.nixlore.dev>
References: <90883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90883#issuecomment-646569952
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks great.

* Checked the changes.
* Checked the diffs of old and new directory trees, looking fine.
* Checked that `.pc` file looks okay.

Some extra patches:

* Cryptsetup: https://gitlab.com/cryptsetup/cryptsetup/-/issues/556#note_334458143
* multipath-tools: https://www.redhat.com/archives/dm-devel/2020-May/msg00381.html or better https://www.redhat.com/archives/dm-devel/2020-May/msg00261.html
* zmap is weird:

```
/nix/store/bh3r88sv8wckwmfyhjxbqmxcha0hrm8h-binutils-2.31.1/bin/ld: /nix/store/c2rlh7xa8fcgg7qz8pl76ipvvb172c6k-glibc-2.30/lib/crt1.o: in function `_start':
/build/glibc-2.30/csu/../sysdeps/x86_64/start.S:104: undefined reference to `main'
collect2: error: ld returned 1 exit status
/nix/store/5hplxs3kprdp6v62qk3di6a1m1s1paiq-bash-4.4-p23/bin/bash: -I/nix/store/10wxs7b7pl3fi1z9byn87r0lf3wcnvqv-json-c-0.14-dev/include/json-c: No such file or directory
make[2]: *** [lib/CMakeFiles/zmaplib.dir/build.make:109: lib/CMakeFiles/zmaplib.dir/logger.c.o] Error 127
make[2]: *** Waiting for unfinished jobs....
/nix/store/bh3r88sv8wckwmfyhjxbqmxcha0hrm8h-binutils-2.31.1/bin/ld: /nix/store/c2rlh7xa8fcgg7qz8pl76ipvvb172c6k-glibc-2.30/lib/crt1.o: in function `_start':
/build/glibc-2.30/csu/../sysdeps/x86_64/start.S:104: undefined reference to `main'
collect2: error: ld returned 1 exit status
/nix/store/5hplxs3kprdp6v62qk3di6a1m1s1paiq-bash-4.4-p23/bin/bash: -I/nix/store/10wxs7b7pl3fi1z9byn87r0lf3wcnvqv-json-c-0.14-dev/include/json-c: No such file or directory
make[2]: *** [lib/CMakeFiles/zmaplib.dir/build.make:83: lib/CMakeFiles/zmaplib.dir/blacklist.c.o] Error 127
/nix/store/bh3r88sv8wckwmfyhjxbqmxcha0hrm8h-binutils-2.31.1/bin/ld: /nix/store/c2rlh7xa8fcgg7qz8pl76ipvvb172c6k-glibc-2.30/lib/crt1.o: in function `_start':
/build/glibc-2.30/csu/../sysdeps/x86_64/start.S:104: undefined reference to `main'
collect2: error: ld returned 1 exit status
/nix/store/5hplxs3kprdp6v62qk3di6a1m1s1paiq-bash-4.4-p23/bin/bash: -I/nix/store/10wxs7b7pl3fi1z9byn87r0lf3wcnvqv-json-c-0.14-dev/include/json-c: No such file or directory
make[2]: *** [lib/CMakeFiles/zmaplib.dir/build.make:122: lib/CMakeFiles/zmaplib.dir/pbm.c.o] Error 127
/nix/store/bh3r88sv8wckwmfyhjxbqmxcha0hrm8h-binutils-2.31.1/bin/ld: /nix/store/c2rlh7xa8fcgg7qz8pl76ipvvb172c6k-glibc-2.30/lib/crt1.o: in function `_start':
/build/glibc-2.30/csu/../sysdeps/x86_64/start.S:104: undefined reference to `main'
collect2: error: ld returned 1 exit status
/nix/store/5hplxs3kprdp6v62qk3di6a1m1s1paiq-bash-4.4-p23/bin/bash: -I/nix/store/10wxs7b7pl3fi1z9byn87r0lf3wcnvqv-json-c-0.14-dev/include/json-c: No such file or directory
make[2]: *** [lib/CMakeFiles/zmaplib.dir/build.make:96: lib/CMakeFiles/zmaplib.dir/constraint.c.o] Error 127
make[1]: *** [CMakeFiles/Makefile2:139: lib/CMakeFiles/zmaplib.dir/all] Error 2
```

looks like a linking error but Void did not need any patch https://github.com/void-linux/void-packages/commit/701b122db4d161b5d51268c828c0c494e4be8796
