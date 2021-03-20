From: "gurjeet" <gurjeet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build Guile bindings for GnuTLS package
Date: Sat, 20 Mar 2021 17:15:02 +0000
Message-ID: <117042.c803428529@nixpkgs.nixlore.dev>
In-Reply-To: <117042@nixpkgs.nixlore.dev>
References: <117042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117042#issuecomment-803428529
X-GitHub-Login: gurjeet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry I forgot to show the error message I get. Please see it pasted below. The command exits with code 100.

/cc
@edolstra @fpletz (maintainers of pkgs/development/libraries/gnutls/default.nix)
@bobrik , @jonringer, @lopsided98 (last 3 committers to above mentioned file)
@civodul (Since Ludo is all things Guile :-) Your perspective might help solve this faster)
```
$ nix-env -f ~/dev/NIXPKGS --keep-failed -iA gnutls
...
...
...
make[4]: Leaving directory '/private/tmp/nix-build-gnutls-3.6.15.drv-6/gnutls-3.6.15/guile/src'
make[3]: Leaving directory '/private/tmp/nix-build-gnutls-3.6.15.drv-6/gnutls-3.6.15/guile/src'
make[3]: Entering directory '/private/tmp/nix-build-gnutls-3.6.15.drv-6/gnutls-3.6.15/guile'
  GEN      modules/gnutls.scm
  GUILEC   modules/gnutls.go
  GUILEC   modules/gnutls/extra.go
Backtrace:
Backtrace:
In ice-9/boot-9.scm:
In  ice-9/psyntax.scm :
 705:2 19 (call-with-prompt _ _ #<procedure default-prompt-handle?>)
In ice-9/eval.scm:
    619:8 18 (_ #(#(#<directory (guile-user) 10c128140>)))
    155:9 17 (_ _)
In srfi/srfi-1.scm:
    640:9 16    285:10 19 (parse _ (("placeholder" placeholder)) (()) _ c&e (# #) #)
(for-each #<procedure 10c76f280 at scripts/compile.scm?> ?)
In scripts/compile.scm:
   264:26 15 (_ _)
In system/base/target.scm:
     57:6 14 (with-target _ _)
In system/base/compile.scm:
In ice-9/eval.scm:
   293:34 18 (_ #<module (#{ g77}#) 10f8340a0>)
    152:6 13 (compile-file _ #:output-file _ #:from _ #:to _ #:env _ ?)
     43:4 12 (call-once _)
In ice-9/boot-9.scm:
In ice-9/boot-9.scm:
    841:4 11 (with-throw-handler _ _ _)
   2874:4 17 (define-module* _ #:filename _ #:pure _ #:version _ # _ ?)
In system/base/compile.scm:
    59:11 10 (_)
   155:11  9 (_ #<closed: file 10c2e0850>)
   235:18  8 (read-and-compile #<input: gnutls.scm 14> #:from _ #:to ?)
   183:32  7 (compile-fold (#<procedure compile-tree-il (x e opts)>) ?)
  2071:24 16 (call-with-deferred-observers _)
In ice-9/boot-9.scm:
  2887:24 15 (_)
   2312:4  6 (save-module-excursion #<procedure 10c719580 at languag?>)
In language/scheme/compile-tree-il.scm:
    31:15  5 (_)
   222:17 14 (map1 (((gnutls))))
  2800:17 13 (resolve-interface (gnutls) #:select _ #:hide _ #:prefix ?)
In ice-9/psyntax.scm:
  1262:36  4 (expand-top-sequence ((eval-when (expand load eval) ?)) ?)
In ice-9/threads.scm:
    390:8 12 (_ _)
In ice-9/boot-9.scm:
  2726:13 11 (_)
In ice-9/threads.scm:
    390:8 10 (_ _)
In ice-9/boot-9.scm:
  2994:20  9 (_)
   2312:4  8 (save-module-excursion _)
  1209:24  3 (parse _ (("placeholder" placeholder)) ((top) #(# # ?)) ?)
  3014:26  7 (_)
In unknown file:
           6 (primitive-load-path "gnutls" #<procedure 10fd813a0 at ?>)
In ice-9/eval.scm:
   721:20  5 (primitive-eval (eval-when (expand load eval) (# # #) #))
In ice-9/psyntax.scm:
  1262:36  4 (expand-top-sequence ((eval-when (expand load eval) ?)) ?)
   285:10  2 (parse _ (("placeholder" placeholder)) ((top) #(# # ?)) ?)
In unknown file:
           1 (load-extension "/private/tmp/nix-build-gnutls-3.6.15.?" ?)
In ice-9/boot-9.scm:
   752:25  0 (dispatch-exception _ _ _)

ice-9/boot-9.scm:752:25: In procedure dispatch-exception:
In procedure dynamic-link: file: "/private/tmp/nix-build-gnutls-3.6.15.drv-6/gnutls-3.6.15/guile/src/guile-gnutls-v-2", message: "file not found"
make[3]: *** [Makefile:2521: modules/gnutls.go] Error 1
make[3]: *** Waiting for unfinished jobs....
  1209:24  3 (parse _ (("placeholder" placeholder)) ((top) #(# # ?)) ?)
   285:10  2 (parse _ (("placeholder" placeholder)) ((top) #(# # ?)) ?)
In unknown file:
           1 (load-extension "/private/tmp/nix-build-gnutls-3.6.15.?" ?)
In ice-9/boot-9.scm:
   752:25  0 (dispatch-exception _ _ _)

ice-9/boot-9.scm:752:25: In procedure dispatch-exception:
In procedure dynamic-link: file: "/private/tmp/nix-build-gnutls-3.6.15.drv-6/gnutls-3.6.15/guile/src/guile-gnutls-v-2", message: "file not found"
make[3]: *** [Makefile:2521: modules/gnutls/extra.go] Error 1
make[3]: Leaving directory '/private/tmp/nix-build-gnutls-3.6.15.drv-6/gnutls-3.6.15/guile'
make[2]: *** [Makefile:2000: all-recursive] Error 1
make[2]: Leaving directory '/private/tmp/nix-build-gnutls-3.6.15.drv-6/gnutls-3.6.15/guile'
make[1]: *** [Makefile:1767: all-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-gnutls-3.6.15.drv-6/gnutls-3.6.15'
make: *** [Makefile:1692: all] Error 2
note: keeping build directory '/private/tmp/nix-build-gnutls-3.6.15.drv-6'
builder for '/nix/store/9azqdfkbbn5rcq409pdgp8nyddazwldl-gnutls-3.6.15.drv' failed with exit code 2
error: build of '/nix/store/9azqdfkbbn5rcq409pdgp8nyddazwldl-gnutls-3.6.15.drv' failed

```
