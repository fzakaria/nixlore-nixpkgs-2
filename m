From: "zoranbosnjak" <zoranbosnjak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnutls does not build with pkgsMusl
Date: Sat, 07 Jun 2025 16:32:05 +0000
Message-ID: <119568.c2952731048@nixpkgs.nixlore.dev>
In-Reply-To: <119568@nixpkgs.nixlore.dev>
References: <119568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119568#issuecomment-2952731048
X-GitHub-Login: zoranbosnjak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MisileLab I have just noticed 2 different failure modes, depending on the nix packages revision:

* Your revision fails at **patch stage** (3433550d61f8fddffd7d99633490fbfcfabcc3a6),  the revision just before that builds ok.
* There are other changes to the gnutls folder and it looks like the patch stage was fixed. The latest master revision makes more build progress and it fails at **test stage** (8a50b1478b81cc5d9f4f7e4c40bbce87de106130). I have consulted the maintainer @vcunat about his latest commit (7415c596dcb19e221356b1b9103d190eba85232a) - commenting out failed tests, but he says he was fixing unrelated problem.

Anyway, here are the steps I used to reproduce the first case

```
$ nix repl
Nix 2.28.1
Type :? for help.
nix-repl> :l https://github.com/NixOS/nixpkgs/archive/3433550d61f8fddffd7d99633490fbfcfabcc3a6.tar.gz
Added 23768 variables.

nix-repl> :b pkgsMusl.gnutls                                                            error: builder for '/nix/store/xg99ylaslyydy5xzwqdmn8rpjz08zb6k-gnutls-3.8.9.drv' failed with exit code 1;
       last 25 log lines:
       > applying patch /nix/store/05qv74pm6yz68igyyzkmb0w4cqsq9k56-nix-ssl-cert-file.patch
       > patching file lib/system/certs.c
       > applying patch /nix/store/bd3xgwcxc5w5km6wka7wx8mfq581f9ng-revert-dlopen-compression.patch
       > patching file lib/Makefile.am
       > Hunk #1 FAILED at 156.
       > 1 out of 1 hunk FAILED -- saving rejects to file lib/Makefile.am.rej
       > patching file lib/compress.c
       > Hunk #2 FAILED at 20.
       > Hunk #3 FAILED at 41.
       > Hunk #4 succeeded at 145 (offset -107 lines).
       > Hunk #5 FAILED at 314.
       > Hunk #6 FAILED at 341.
       > Hunk #7 FAILED at 352.
       > Hunk #8 FAILED at 364.
       > Hunk #9 FAILED at 394.
       > Hunk #10 FAILED at 405.
       > Hunk #11 FAILED at 416.
       > 9 out of 11 hunks FAILED -- saving rejects to file lib/compress.c.rej
       > patching file lib/compress.h
       > patching file lib/ext/compress_certificate.c
       > patching file lib/global.c
       > Hunk #2 succeeded at 416 (offset 1 line).
       > patching file tests/tls13/compress-cert-cli.c
       > Hunk #1 FAILED at 23.
       > 1 out of 2 hunks FAILED -- saving rejects to file tests/tls13/compress-cert-cli.c.rej
       For full logs, run:
         nix-store -l /nix/store/xg99ylaslyydy5xzwqdmn8rpjz08zb6k-gnutls-3.8.9.drv
[0 built (1 failed)]
```

And here it is for the second case

```
$ nix repl 
Nix 2.28.1
Type :? for help.
nix-repl> :l https://github.com/NixOS/nixpkgs/archive/8a50b1478b81cc5d9f4f7e4c40bbce87de106130.tar.gz
Added 24850 variables.

nix-repl> :b pkgsMusl.gnutls 
error: builder for '/nix/store/j3002jbrywvhxa3dl0s6fncv007dky60-gnutls-3.8.9.drv' failed with exit code 2;
       last 25 log lines:
       > SKIP p11-kit-load.sh (exit status: 77)
       >
       > ============================================================================
       > Testsuite summary for GnuTLS 3.8.9
       > ============================================================================
       > # TOTAL: 504
       > # PASS:  442
       > # SKIP:  55
       > # XFAIL: 0
       > # FAIL:  7
       > # XPASS: 0
       > # ERROR: 0
       > ============================================================================
       > See tests/test-suite.log
       > Please report to bugs@gnutls.org
       > ============================================================================
       > make[4]: *** [Makefile:10219: test-suite.log] Error 1
       > make[4]: Leaving directory '/tmp/nix-build-gnutls-3.8.9.drv-0/gnutls-3.8.9/tests'
       > make[3]: *** [Makefile:10327: check-TESTS] Error 2
       > make[3]: Leaving directory '/tmp/nix-build-gnutls-3.8.9.drv-0/gnutls-3.8.9/tests'
       > make[2]: *** [Makefile:13596: check-am] Error 2
       > make[2]: Leaving directory '/tmp/nix-build-gnutls-3.8.9.drv-0/gnutls-3.8.9/tests'
       > make[1]: *** [Makefile:10111: check-recursive] Error 1
       > make[1]: Leaving directory '/tmp/nix-build-gnutls-3.8.9.drv-0/gnutls-3.8.9/tests'
       > make: *** [Makefile:2922: check-recursive] Error 1
       For full logs, run:
         nix-store -l /nix/store/j3002jbrywvhxa3dl0s6fncv007dky60-gnutls-3.8.9.drv
[0 built (1 failed), 0.0 MiB DL]
```

Attaching both complete log files

[a.log](https://github.com/user-attachments/files/20639591/a.log)

[b.log](https://github.com/user-attachments/files/20639594/b.log)
