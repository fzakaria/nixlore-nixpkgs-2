From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openexr_2: fix CVE-2021-3933, enable tests
Date: Thu, 29 Jun 2023 10:49:28 +0000
Message-ID: <234754.c1612867936@nixpkgs.nixlore.dev>
In-Reply-To: <234754@nixpkgs.nixlore.dev>
References: <234754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234754#issuecomment-1612867936
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure. OfBorg on #240296 has failed three times on x86_64-linux so far due to openexr.  Here's an example:

```
error: builder for '/nix/store/gk65p5cw1r60fc8cgn6syyd95mscq7fg-openexr-2.5.8.drv' failed with exit code 2;
       last 10 log lines:
       >
       >
       > 80% tests passed, 1 tests failed out of 5
       >
       > Total Test time (real) = 1501.89 sec
       >
       > The following tests FAILED:
       >          4 - OpenEXR.IlmImf (Timeout)
       > Errors while running CTest
       > make: *** [Makefile:71: test] Error 8
       For full logs, run 'nix log /nix/store/gk65p5cw1r60fc8cgn6syyd95mscq7fg-openexr-2.5.8.drv'.
```

I suspect the difference is that, in your example, OfBorg has been told to build openexr, so once it gets to that point, that's the only thing that machine is building.  Whereas in my example, it's building other things at the same time, so there'll be more load over all.  That matches my experience on my personal machine too, where every build of dependent packages I've done recently has failed due to openexr, but when I build it on its own, the problem goes away, and I can then finish the rest of my build with no probelm.
