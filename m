From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] http-parser: fix build on armv7l-linux
Date: Wed, 09 Feb 2022 12:36:51 +0000
Message-ID: <158419.c1033716065@nixpkgs.nixlore.dev>
In-Reply-To: <158419@nixpkgs.nixlore.dev>
References: <158419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158419#issuecomment-1033716065
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm that the build succeeds!

Building on master:
```
$ nix-build $NIXPKGS --argstr system armv7l-linux -A http-parser
this derivation will be built:
  /nix/store/sgmaw3fxpy2b6d4733v62ki54lf2n3db-http-parser-2.9.4.drv
building '/nix/store/sgmaw3fxpy2b6d4733v62ki54lf2n3db-http-parser-2.9.4.drv'...
...
       > http_parser v2.9.4 (0x020904)
       > sizeof(http_parser) = 32
       > test_g: test.c:4224: main: Assertion `sizeof(http_parser) == 4 + 4 + 8 + 2 + 2 + 4 + sizeof(void *)' failed.
       > qemu: uncaught target signal 6 (Aborted) - core dumped
       > make: *** [Makefile:76: test] Aborted (core dumped)
       For full logs, run 'nix log /nix/store/sgmaw3fxpy2b6d4733v62ki54lf2n3db-http-parser-2.9.4.drv'.
```

Building on this branch:
```
$ nix-build $NIXPKGS --argstr system armv7l-linux -A http-parser
/nix/store/gz51hirawvrym179ngr0lsf330am1627-http-parser-2.9.4
````
