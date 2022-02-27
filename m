From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mimalloc: 2.0.2 -> 2.0.5
Date: Sun, 27 Feb 2022 23:46:39 +0000
Message-ID: <162042.c1053726568@nixpkgs.nixlore.dev>
In-Reply-To: <162042@nixpkgs.nixlore.dev>
References: <162042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162042#issuecomment-1053726568
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The above problem is resolved by
```postPatch = ''
    substituteInPlace src/random.c \
      --replace '#include <CommonCrypto/CommonRandom.h>' \
        $'#include <CommonCrypto/CommonCryptor.h>\n#include <CommonCrypto/CommonRandom.h>'
  '';
```
But then we get
```
/nix/store/18i795dcmzx2jlc7560nf65qybp0y41p-clang-wrapper-11.1.0/bin/clang -DMI_MALLOC_OVERRIDE -DMI_OSX_INTERPOSE=1 -DMI_OSX_ZONE=1 -DMI_SHARED_LIB -DMI_SHARED_LIB_EXPORT -Dmimalloc_EXPORTS -I/tmp/nix-build-mimalloc-2.0.5.drv-2/source/include -std=c11 -O3 -DNDEBUG -fPIC -Wall -Wextra -Wno-unknown-pragmas -fvisibility=hidden -Wstrict-prototypes -Wpedantic -Wno-static-in-inline -ftls-model=initial-exec -fno-builtin-malloc -std=gnu11 -MD -MT CMakeFiles/mimalloc.dir/src/alloc.c.o -MF CMakeFiles/mimalloc.dir/src/alloc.c.o.d -o CMakeFiles/mimalloc.dir/src/alloc.c.o -c /tmp/nix-build-mimalloc-2.0.5.drv-2/source/src/alloc.c
In file included from /tmp/nix-build-mimalloc-2.0.5.drv-2/source/src/alloc.c:19:
/tmp/nix-build-mimalloc-2.0.5.drv-2/source/src/alloc-override.c:80:21: error: use of undeclared identifier 'aligned_alloc'; did you mean 'mi_aligned_alloc'?
    MI_INTERPOSE_MI(aligned_alloc),
                    ^~~~~~~~~~~~~
                    mi_aligned_alloc
```
