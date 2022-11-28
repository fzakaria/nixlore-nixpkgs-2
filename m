From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tts: migrate to torch source builds; torchaudio: init at 0.13.0
Date: Mon, 28 Nov 2022 00:13:04 +0000
Message-ID: <203136.c1328378859@nixpkgs.nixlore.dev>
In-Reply-To: <203136@nixpkgs.nixlore.dev>
References: <203136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203136#issuecomment-1328378859
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to build the kaldi fork, but our torch source build lacks header files.
```
kaldi> /build/source/src/matrix/../matrix/kaldi-vector.h:6:10: fatal error: torch/torch.h: No such file or directory
kaldi>     6 | #include <torch/torch.h>
kaldi>       |          ^~~~~~~~~~~~~~~
kaldi> compilation terminated.
kaldi> make[2]: *** [src/matrix/CMakeFiles/kaldi-matrix.dir/build.make:202: src/matrix/CMakeFiles/kaldi-matrix.dir/sparse-matrix.cc.o] Error 1
kaldi> make[2]: *** [src/matrix/CMakeFiles/kaldi-matrix.dir/build.make:160: src/matrix/CMakeFiles/kaldi-matrix.dir/packed-matrix.cc.o] Error 1
kaldi> make[1]: *** [CMakeFiles/Makefile2:1797: src/matrix/CMakeFiles/kaldi-matrix.dir/all] Error 2
kaldi> make: *** [Makefile:136: all] Error 2
