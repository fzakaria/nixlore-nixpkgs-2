From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sigtool: 0.1.0 -> 0.1.2
Date: Sat, 25 Sep 2021 01:35:48 +0000
Message-ID: <139272.c926990455@nixpkgs.nixlore.dev>
In-Reply-To: <139272@nixpkgs.nixlore.dev>
References: <139272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139272#issuecomment-926990455
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are a couple of errors on darwin-x86_64 those seem unrelated though
```
error: builder for '/nix/store/c5ha99chbxbz23r52kxy01bpz091vxcp-ocaml4.10.2-cairo2-0.6.2.drv' failed with
exit code 1;
       last 10 log lines:
       > ld: warning: building for macOS, but linking in object file (/nix/store/wxic85l63rrwrmsm7j4mdn21p
wviyqg4-ocaml-4.10.2/lib/ocaml/str.a(str.o)) built for free standing
       > ld: warning: building for macOS, but linking in object file (/nix/store/wxic85l63rrwrmsm7j4mdn21p
wviyqg4-ocaml-4.10.2/lib/ocaml/unix.a(unixLabels.o)) built for free standing
       > ld: warning: building for macOS, but linking in object file (/nix/store/wxic85l63rrwrmsm7j4mdn21p
wviyqg4-ocaml-4.10.2/lib/ocaml/unix.a(unix.o)) built for free standing
       >        clang src/cairo_stubs.o
       > clang-7: warning: argument unused during compilation: '-fno-strict-overflow' [-Wunused-command-li
ne-argument]
       >   ocamlmklib src/dllcairo_stubs.so,src/libcairo_stubs.a (exit 2)
       > (cd _build/default && /nix/store/wxic85l63rrwrmsm7j4mdn21pwviyqg4-ocaml-4.10.2/bin/ocamlmklib.opt
 -g -o src/cairo_stubs src/cairo_stubs.o -L/nix/store/87zdmq8zzfa5ziwk3rpd3zcfvnvkkhc2-freetype-2.11.0/lib
 -lfreetype -L/nix/store/4xm5n60w0pjkmyfq0xgx529i8vmss1p4-fontconfig-2.13.94-lib/lib -L/nix/store/87zdmq8z
zfa5ziwk3rpd3zcfvnvkkhc2-freetype-2.11.0/lib -lfontconfig -lfreetype -L/nix/store/bk0gd6aqcdv69zj31j2z4a80
wing4z72-cairo-1.16.0/lib -lcairo)
       > ld: file not found: /System/Library/Frameworks/ApplicationServices.framework/Versions/A/Applicati
onServices for architecture x86_64
       > clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
       >
       For full logs, run 'nix log /nix/store/c5ha99chbxbz23r52kxy01bpz091vxcp-ocaml4.10.2-cairo2-0.6.2.dr
v'.
```
this one just seems like a straightforward missing application framework.

and

```
error: builder for '/nix/store/nb6dj5yq7gr74kwzsadhf1yhki7lcwjx-python3.9-beautifulsoup4-4.10.0.drv' faile
d with exit code 1;
       last 10 log lines:
       >         soup = self.soup(markup)
       > >       self.assertEqual('Sacr\xe9 bleu!', soup.root.string)
       > E       AttributeError: 'NoneType' object has no attribute 'string'
       >
       > bs4/testing.py:1002: AttributeError
       > =========================== short test summary info ============================
       > FAILED bs4/tests/test_lxml.py::LXMLTreeBuilderSmokeTest::test_real_hebrew_document
       > FAILED bs4/tests/test_lxml.py::LXMLTreeBuilderSmokeTest::test_smart_quotes_converted_on_the_way_i
n
       > FAILED bs4/tests/test_lxml.py::LXMLXMLTreeBuilderSmokeTest::test_can_parse_unicode_document
       > ======================== 3 failed, 514 passed in 8.02s =========================
       For full logs, run 'nix log /nix/store/nb6dj5yq7gr74kwzsadhf1yhki7lcwjx-python3.9-beautifulsoup4-4.
10.0.drv'.
```
