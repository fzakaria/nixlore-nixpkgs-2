From: "peterbecich" <peterbecich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Networkd: bash: Argument list too long
Date: Sun, 23 Jan 2022 03:47:57 +0000
Message-ID: <97475.c1019407088@nixpkgs.nixlore.dev>
In-Reply-To: <97475@nixpkgs.nixlore.dev>
References: <97475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97475#issuecomment-1019407088
X-GitHub-Login: peterbecich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can also be seen here
```
% nix build -f default.nix
...
error: builder for '/nix/store/zxapsaxkkbcbv39dlzbxfmplmadfg8nn-ghc-shell-for-packages.drv' failed with exit code 1;
       last 2 log lines:
       > 
       > ErroSysError{executing '/nix/store/3365c8gpdcw0vzyk2n4zdzmmns3z6p8x-bash-4.4-p23/bin/bash': 
           Argument list too long
```

https://github.com/peterbecich/cabal-resolver-issue/commit/fd662b47d478f6a9f3f30e8cd4ac3fd3bbfdb0fd

It is a large Haskell project with many packages.

-----------------------

~I have probably solved it by updating from Bash 4.4 to 5.1.~
https://github.com/peterbecich/cabal-resolver-issue/commit/8beaf8a0a22c030e216e12fad2a55c2e483ad72e
Bash 5.1 is available in Nixpkgs 21.11: https://search.nixos.org/packages?channel=21.11&show=bash&from=0&size=50&sort=relevance&type=packages&query=bash

Bash 5.1 has the same error: 
```
bash-5.1-p8/bin/bash': Argument list too long
```
