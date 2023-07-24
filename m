From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash: disable parallel building on darwin
Date: Mon, 24 Jul 2023 21:49:30 +0000
Message-ID: <245066.c1648674985@nixpkgs.nixlore.dev>
In-Reply-To: <245066@nixpkgs.nixlore.dev>
References: <245066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245066#issuecomment-1648674985
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The change looks good. I was not able to reproduce parallel build failure locally on `x86_64-darwin` VM. Not sure if I'm holding it wrong:
```
$ while :; do nix build --impure --expr 'with import ./. {}; bash.overrideAttrs (oa: { makeFlags = "--shuffle"; nativeBuildInputs = oa.nativeBuildInputs ++ [ gnumake ]; })' --cores 8 --rebuild || break; echo again; done
again
again
again
again
again
again
again
again
again
again
again
again
again
again
again
...
```
Looking at your error snippet I think it's a matter of missing dependency on (transitive) `libintl.h` by `unwind_prot.c`:

I wonder if something like this is enough for you to fix parallel failures:
```diff
--- a/Makefile.in
+++ b/Makefile.in
@@ -1432,6 +1432,7 @@ siglist.o: bashintl.h ${LIBINTL_H} $(BASHINCDIR)/gettext.h
 subst.o: bashintl.h ${LIBINTL_H} $(BASHINCDIR)/gettext.h
 test.o: bashintl.h ${LIBINTL_H} $(BASHINCDIR)/gettext.h
 trap.o: bashintl.h ${LIBINTL_H} $(BASHINCDIR)/gettext.h
+unwind_prot.o: bashintl.h ${LIBINTL_H} $(BASHINCDIR)/gettext.h
 variables.o: bashintl.h ${LIBINTL_H} $(BASHINCDIR)/gettext.h
 version.o: bashintl.h ${LIBINTL_H} $(BASHINCDIR)/gettext.h
 xmalloc.o: bashintl.h ${LIBINTL_H} $(BASHINCDIR)/gettext.h
```
Reproduced manually on a `bash` `git` checkout as:
```
$ nix develop nixpkgs#bash
$$ ./configure
$$ make unwind_prot.o
...
In file included from unwind_prot.c:51:
In file included from ./bashintl.h:30:
./include/gettext.h:27:11: fatal error: 'libintl.h' file not found
# include <libintl.h>
          ^~~~~~~~~~~
1 error generated.
make: *** [Makefile:106: unwind_prot.o] Error 1
```
Looks like a legit upstream bug.
