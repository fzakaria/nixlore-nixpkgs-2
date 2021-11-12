From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-next] libreoffice*: update and fix build
Date: Fri, 12 Nov 2021 12:52:53 +0000
Message-ID: <145589.c967097532@nixpkgs.nixlore.dev>
In-Reply-To: <145589@nixpkgs.nixlore.dev>
References: <145589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145589#issuecomment-967097532
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/joerg/.cache/nixpkgs-review/pr-145589/build.nix
error: builder for '/nix/store/m0j5f0lsvm2vg7lc1as5vx98q0f7g169-libreoffice-7.2.2.2.drv' failed with exit code 2;
       last 10 log lines:
       >     # for exception catching
       >
       > You can limit the execution to just one particular test by:
       >
       > [CUT] package2_test
       > make CPPUNIT_TEST_NAME="testXYZ" ...above mentioned params...
       >
       > make[1]: *** [/build/libreoffice-7.2.2.2/solenv/gbuild/CppunitTest.mk:125: /build/libreoffice-7.2.2.2/workdir/CppunitTest/i18npool_test_breakiterator.test] Error 1
       > make[1]: *** Waiting for unfinished jobs....
       > make: *** [Makefile:289: build] Error 2
       For full logs, run 'nix log /nix/store/m0j5f0lsvm2vg7lc1as5vx98q0f7g169-libreoffice-7.2.2.2.drv'.
error: 1 dependencies of derivation '/nix/store/ksr4d26bnjsqc3ndq0vgajrfpqhkkcd5-libreoffice-7.2.2.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vmi2xrvgjrlc1zs2d2k9i8aqyn2a4m9k-review-shell.drv' failed to build

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/145589

1 package marked as broken and skipped:
odpdown

1 package failed to build:
libreoffice-qt

5 packages built:
libreoffice libreoffice-fresh libreoffice-fresh-unwrapped libreoffice-unwrapped unoconv

error: build log of '/nix/store/hr85020dz0bdb2mcvxdawzjm5gy0l5f6-libreoffice-7.1.7.2.drv' is not available
error: build log of '/nix/store/8lix29rxkbzmsl86y3dwn3b9xfafgslj-libreoffice-7.1.7.2' is not available
error: build log of '/nix/store/pws6gc8mc3wzzrcf5fbs1pgc022bjy71-libreoffice-7.2.2.2.drv' is not available
error: build log of '/nix/store/6aifavk025lr9zbrzrwvnbjjz7hkgyzd-libreoffice-7.2.2.2' is not available
```
