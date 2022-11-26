From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tts: migrate to torch source builds; torchaudio: init at 0.13.0
Date: Sat, 26 Nov 2022 22:42:29 +0000
Message-ID: <203136.c1328125745@nixpkgs.nixlore.dev>
In-Reply-To: <203136@nixpkgs.nixlore.dev>
References: <203136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203136#issuecomment-1328125745
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build currently fails because it can't find some header file:

````
torchaudio> FAILED: torchaudio/csrc/CMakeFiles/libtorchaudio.dir/kaldi.cpp.o 
torchaudio> /nix/store/dq0xwmsk1g0i2ayg6pb7y87na2knzylh-gcc-wrapper-11.3.0/bin/g++ -DINCLUDE_KALDI -DINCLUDE_SOX -DUSE_C10D_GLOO -DUSE_DISTRIBUTED -DUSE_RPC -DUSE_TENSORPIPE -Dlibtorchaudio_EXPORTS -I/build/source -isystem /nix/store/hsy4nya1yb9sn8c40863x8igck4z9bzi-python3.10-torch-1.13.0/lib/python3.10/site-packages/torch/include -isystem /nix/store/hsy4nya1yb9sn8c40863x8igck4z9bzi-python3.10-torch-1.13.0/lib/python3.10/site-packages/torch/include/torch/csrc/api/include -Wall -D_GLIBCXX_USE_CXX11_ABI=1 -O3 -DNDEBUG -fPIC -D_GLIBCXX_USE_CXX11_ABI=1 -fopenmp -std=gnu++14 -MD -MT torchaudio/csrc/CMakeFiles/libtorchaudio.dir/kaldi.cpp.o -MF torchaudio/csrc/CMakeFiles/libtorchaudio.dir/kaldi.cpp.o.d -o torchaudio/csrc/CMakeFiles/libtorchaudio.dir/kaldi.cpp.o -c /build/source/torchaudio/csrc/kaldi.cpp
torchaudio> /build/source/torchaudio/csrc/kaldi.cpp:2:10: fatal error: feat/pitch-functions.h: No such file or directory
torchaudio>     2 | #include "feat/pitch-functions.h"
torchaudio>       |          ^~~~~~~~~~~~~~~~~~~~~~~~
torchaudio> compilation terminated.
````

The header file is part of the `ptyhon3.pkgs.torchaudio.kaldi.dev` output and `kaldi'`  is in `buildInputs`, but since kaldi does not provide pkg-config support :shrug: 

```
include/kaldi/feat/pitch-functions.h
```

Tried
- ``-DCMAKE_INCLUDE_PATH=${lib.getDev kaldi'}/include/kaldi``
- `-DCMAKE_CXX_FLAGS=-I${lib.getDev kaldi'}/include/kaldi`, 
- ``NIX_CFLAGS_COMPILE = "-I${lib.getDev kaldi'}/include/kaldi";``

without success.
