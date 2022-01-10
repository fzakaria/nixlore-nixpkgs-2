From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: fix build on darwin
Date: Mon, 10 Jan 2022 17:01:33 +0000
Message-ID: <154302.c1009132103@nixpkgs.nixlore.dev>
In-Reply-To: <154302@nixpkgs.nixlore.dev>
References: <154302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154302#issuecomment-1009132103
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `idris2` build error doesn't appear related to `zsh` as best as I can tell:

```
make[1]: Entering directory '/private/tmp/nix-build-idris2-0.5.1.drv-0/source'
make -C libs/prelude IDRIS2=/private/tmp/nix-build-idris2-0.5.1.drv-0/source/build/exec/idris2 IDRIS2_INC_CGS=chez IDRIS2_PATH="/private/tmp/nix-build-idris2-0.5.1.drv-0/source/libs/prelude/build/ttc:/private/tmp/nix-build-idris2-0.5.1.drv-0/source/libs/base/build/ttc:/private/tmp/nix-build-idris2-0.5.1.drv-0/source/libs/contrib/build/ttc:/private/tmp/nix-build-idris2-0.5.1.drv-0/source/libs/network/build/ttc:/private/tmp/nix-build-idris2-0.5.1.drv-0/source/libs/test/build/ttc"
make[2]: Entering directory '/private/tmp/nix-build-idris2-0.5.1.drv-0/source/libs/prelude'
/private/tmp/nix-build-idris2-0.5.1.drv-0/source/build/exec/idris2 --build prelude.ipkg
Exception: (while loading libidris2_support.dylib) dlopen(libidris2_support.dylib, 0x0002): tried: '/nix/store/cz7smiama0px8cx9kvmz3c3rqbpw93cp-swift-corefoundation-unstable-2018-09-14/Library/Frameworks/libidris2_support.dylib' (no such file), '/nix/store/cz7smiama0px8cx9kvmz3c3rqbpw93cp-swift-corefoundation-unstable-2018-09-14/Library/Frameworks/libidris2_support.dylib' (no such file), 'libidris2_support.dylib' (no such file), '/usr/local/lib/libidris2_support.dylib' (no such file), '/usr/lib/libidris2_support.dylib' (no such file), '/private/tmp/nix-build-idris2-0.5.1.drv-0/source/libs/prelude/libidris2_support.dylib' (no such file), '/usr/local/lib/libidris2_support.dylib' (no such file), '/usr/lib/libidris2_support.dylib' (no such file)
make[2]: *** [Makefile:2: all] Error 255
make[2]: Leaving directory '/private/tmp/nix-build-idris2-0.5.1.drv-0/source/libs/prelude'
make[1]: *** [Makefile:76: prelude] Error 2
make[1]: Leaving directory '/private/tmp/nix-build-idris2-0.5.1.drv-0/source'
make: *** [Makefile:233: bootstrap] Error 2
```

@lovesegfault @veprbl
