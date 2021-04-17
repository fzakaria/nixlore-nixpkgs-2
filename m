From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] sage: 9.2 -> 9.3
Date: Sat, 17 Apr 2021 20:41:17 +0000
Message-ID: <116365.c821884448@nixpkgs.nixlore.dev>
In-Reply-To: <116365@nixpkgs.nixlore.dev>
References: <116365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116365#issuecomment-821884448
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All tests are passing on x86_64! Well, unless you, like ofBorg, have a lot of CPUs (https://github.com/Singular/Singular/issues/1086). The Singular bug is easy to patch but I'll wait a while before I patch it myself.

I downgraded eclib because, weirdly, Sage 9.3 testsuite checks (in https://github.com/sagemath/sage/blob/develop/src/sage/schemes/elliptic_curves/ell_modular_symbols.py#L305) that eclib contains a certain bug. "Problem" is, the demonstrated bug is not present in eclib 20210223 anymore :) I can also just remove the offending line from the test.

There's something weird happening when building Singular on aarch64 but I don't have a machine to debug it. Help wanted :) The error is:
```
checking whether the C compiler works... no
configure: error: in `/build/source/omalloc':
configure: error: C compiler cannot create executables
See `config.log' for more details
configure: error: ./configure failed for omalloc
error: builder for '/nix/store/6p796arxk77cpblx28h72b2cbdk86xs7-singular-4.2.0p2.drv' failed with exit code 77;
```
