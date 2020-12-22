From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] palemoon: 28.16.0 -> 28.17.0
Date: Tue, 22 Dec 2020 12:19:13 +0000
Message-ID: <107329.c749513150@nixpkgs.nixlore.dev>
In-Reply-To: <107329@nixpkgs.nixlore.dev>
References: <107329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107329#issuecomment-749513150
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
8 0:23.04 cd pkix; /nix/store/6mic0pcmp4va0ghx7hn5wl3jl4ll4h2q-gnumake-4.3/bin/make private_export
8 0:23.06 cd certsel; /nix/store/6mic0pcmp4va0ghx7hn5wl3jl4ll4h2q-gnumake-4.3/bin/make private_export
8 0:23.08 Traceback (most recent call last):
8 0:23.08   File "/build/source/platform/config/pythonpath.py", line 56, in <module>
8 0:23.08     main(sys.argv[1:])
8 0:23.08   File "/build/source/platform/config/pythonpath.py", line 48, in main
8 0:23.08     execfile(script, frozenglobals)
8 0:23.08   File "/build/source/platform/python/mozbuild/mozbuild/action/xpidl-process.py", line 20, in <module>
8 0:23.08     from xpidl.typelib import write_typelib
8 0:23.08   File "/build/source/platform/xpcom/idl-parser/xpidl/typelib.py", line 13, in <module>
8 0:23.08     import xpt
8 0:23.08 EOFError: EOF read where object expected
8 0:23.08 Traceback (most recent call last):
8 0:23.08   File "/build/source/platform/config/pythonpath.py", line 56, in <module>
8 0:23.08     main(sys.argv[1:])
8 0:23.08   File "/build/source/platform/config/pythonpath.py", line 48, in main
8 0:23.08     execfile(script, frozenglobals)
8 0:23.08   File "/build/source/platform/python/mozbuild/mozbuild/action/xpidl-process.py", line 20, in <module>
8 0:23.08     from xpidl.typelib import write_typelib
8 0:23.08   File "/build/source/platform/xpcom/idl-parser/xpidl/typelib.py", line 13, in <module>
8 0:23.08     import xpt
8 0:23.08 EOFError: EOF read where object expected
8 0:23.09 make[6]: *** [Makefile:45: ../../../dist/bin/components/autoconfig.xpt] Error 1
8 0:23.09 make[6]: *** Waiting for unfinished jobs....
8 0:23.09 make[6]: *** [Makefile:45: ../../../dist/bin/components/content_html.xpt] Error 1
```
Cannot reproduce, builds past this point on 2 different systems with nix-build & nixpkgs-review, and on ofborg. Is this reproducible on your end, perhaps with a lower amount of build cores too? See [build requisites](https://developer.palemoon.org/build/linux/) as well.

> # Prerequisites
> […]
> * Plenty of free disk space
> * At least 6 GB RAM free depending on number of processor cores (limit using the `mk_add_options MOZ_MAKE_FLAGS="-jN"` option)
