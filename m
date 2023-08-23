From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mstflint: 4.17.0-1 -> 4.25.0-1
Date: Wed, 23 Aug 2023 20:10:48 +0000
Message-ID: <250967.c1690570949@nixpkgs.nixlore.dev>
In-Reply-To: <250967@nixpkgs.nixlore.dev>
References: <250967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250967#issuecomment-1690570949
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 250967` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
> 1 package failed to build:

This is the relevant part of the error as far as I can tell. I havevn't been able to figure out why the file is missing, it present in the source of the uptream here: https://github.com/Mellanox/mstflint/blob/f279c4ce5665a02d4410fa75c698b7c35d427617/tools_layouts/cibfw_layouts.h

Any ideas how to fix this?
```
mstflint> fs3_ops.h:38:10: fatal error: cibfw_layouts.h: No such file or directory
mstflint>    38 | #include <cibfw_layouts.h>
mstflint>       |          ^~~~~~~~~~~~~~~~~
mstflint> compilation terminated.
mstflint> make[3]: *** [Makefile:536: bluefiled_signature_manager.o] Error 1
mstflint> make[3]: Leaving directory '/build/source/mlxfwops/lib'
mstflint> make[2]: *** [Makefile:421: all-recursive] Error 1
mstflint> make[2]: Leaving directory '/build/source/mlxfwops'
mstflint> make[1]: *** [Makefile:558: all-recursive] Error 1
mstflint> make[1]: Leaving directory '/build/source'
mstflint> make: *** [Makefile:443: all] Error 2
error: builder for '/nix/store/b2vg88rsf265zm6c0vifnp8522fh2r6z-mstflint-4.25.0-1.drv' failed with exit code 2;
       last 10 log lines:
       >    38 | #include <cibfw_layouts.h>
       >       |          ^~~~~~~~~~~~~~~~~
       > compilation terminated.
       > make[3]: *** [Makefile:536: bluefiled_signature_manager.o] Error 1
       > make[3]: Leaving directory '/build/source/mlxfwops/lib'
       > make[2]: *** [Makefile:421: all-recursive] Error 1
       > make[2]: Leaving directory '/build/source/mlxfwops'
       > make[1]: *** [Makefile:558: all-recursive] Error 1
       > make[1]: Leaving directory '/build/source'
       > make: *** [Makefile:443: all] Error 2
       For full logs, run 'nix log /nix/store/b2vg88rsf265zm6c0vifnp8522fh2r6z-mstflint-4.25.0-1.drv'.
```
