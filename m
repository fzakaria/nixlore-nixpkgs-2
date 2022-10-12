From: "apraga" <apraga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kent 404 fails to build
Date: Wed, 12 Oct 2022 18:49:23 +0000
Message-ID: <195704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195704
X-GitHub-Login: apraga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. nix profile install --impure  nixpkgs#kent

### Build log
```
gcc -O -g -o /build/bin/x86_64/addCols addCols.o    ../../lib/x86_64/jkweb.a -L/nix/store/79wkk2pxhhc8vi8p3nnvmgyp8pffylgh-mariadb-connector-c-3.2.5/lib/mariadb/ -lmariadb -lstdc++ -lrt -lstdc++ -lrt -lpthread -lssl -lcrypto ../../htslib/libhts.a -L/nix/store/khw90iw4x7h5m4q0v3ip64q11lsqrzph-libpng-apng-1.6.37/lib -lpng16 -lm -lz 
/nix/store/dh600f7nvv102bkqpyiilr6r79qs6qsq-binutils-2.39/bin/ld: ../../lib/x86_64/jkweb.a(htmlPage.o):/build/source/src/lib/../inc/htmshell.h:163: multiple definition of `htmlRecover'; ../../lib/x86_64/jkweb.a(cheapcgi.o):/build/source/src/lib/../inc/htmshell.h:163: first defined here
/nix/store/dh600f7nvv102bkqpyiilr6r79qs6qsq-binutils-2.39/bin/ld: ../../lib/x86_64/jkweb.a(htmshell.o):/build/source/src/lib/../inc/htmshell.h:163: multiple definition of `htmlRecover'; ../../lib/x86_64/jkweb.a(cheapcgi.o):/build/source/src/lib/../inc/htmshell.h:163: first defined here
/nix/store/dh600f7nvv102bkqpyiilr6r79qs6qsq-binutils-2.39/bin/ld: ../../lib/x86_64/jkweb.a(portimpl.o):/build/source/src/lib/../inc/htmshell.h:163: multiple definition of `htmlRecover'; ../../lib/x86_64/jkweb.a(cheapcgi.o):/build/source/src/lib/../inc/htmshell.h:163: first defined here
collect2: error: ld returned 1 exit status
```
Full log : https://gist.github.com/apraga/c8a00a23b3cdadf05214caef226e2064
### Additional context
Using nixpkgs-unstable

### Notify maintainers
@scalavision

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.72-gentoo-dist, Gentoo, noversion, nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(alex): `""`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`



```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/195704
