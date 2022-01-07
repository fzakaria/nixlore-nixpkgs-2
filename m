From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] varnish: build modules for varnish 6 & 7.
Date: Fri, 07 Jan 2022 17:14:20 +0000
Message-ID: <153857.r846817999@nixpkgs.nixlore.dev>
In-Reply-To: <153857@nixpkgs.nixlore.dev>
References: <153857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153857#pullrequestreview-846817999
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`varnish70Packages.modules` fails:

```
***  v1    debug|Debug: Child cleanup complete
***  v1    CLI RX  200
---- v1    Unexpected panic
*    top   failure during reset
#    top  TEST ../src/tests/test02.vtc FAILED (0.648) exit=2
make[1]: *** [Makefile:708: ../src/tests/test02.vtc] Error 2
  CCLD     libvmod_tcp.la
make[1]: Leaving directory '/build/source/src'
make: *** [Makefile:521: check-recursive] Error 1
error: builder for '/nix/store/s483hqww4ggc1ycs50jhqc9hvyc57gxj-varnish-7.0.1-digest-6.6.drv' failed with exit code 2;
       last 10 log lines:
       > ***  v1    debug|
       > ***  v1    debug|
       > ***  v1    debug|Debug: Child cleanup complete
       > ***  v1    CLI RX  200
       > ---- v1    Unexpected panic
       > *    top   failure during reset
       > #    top  TEST ../src/tests/test02.vtc FAILED (0.648) exit=2
       > make[1]: *** [Makefile:708: ../src/tests/test02.vtc] Error 2
       > make[1]: Leaving directory '/build/source/src'
       > make: *** [Makefile:521: check-recursive] Error 1
       For full logs, run 'nix log /nix/store/s483hqww4ggc1ycs50jhqc9hvyc57gxj-varnish-7.0.1-digest-6.6.drv'.
error: build of '/nix/store/40qp25vy8f1l7h3wy7agvdhb2m07fszd-varnish-7.0.1-modules-0.19.0.drv', '/nix/store/s483hqww4ggc1ycs50jhqc9hvyc57gxj-varnish-7.0.1-digest-6.6.drv' failed
```
