From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ngt: 1.8.4 -> 1.12.3-alpha
Date: Tue, 27 Oct 2020 20:34:30 +0000
Message-ID: <101790.c717522554@nixpkgs.nixlore.dev>
In-Reply-To: <101790@nixpkgs.nixlore.dev>
References: <101790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101790#issuecomment-717522554
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Run on OS X Catalina:

Result of `nixpkgs-review pr 101790` [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- ngt
```
/private/var/folders/r4/k85s52jx3555ckj0wty615s00000gp/T/nix-build-NGT-v1.12.3-alpha.drv-0/source/lib/NGT/Index.h:1589:10: warning: 'NGT::GraphAndTreeIndex::verify' hides overloaded virtual function [-Woverloaded-virtual]                                                                                                                                                               bool verify(std::vector<uint8_t> &status, bool info, char mode);                                                                                                                                 ^                                                                                                                                                                                  /private/var/folders/r4/k85s52jx3555ckj0wty615s00000gp/T/nix-build-NGT-v1.12.3-alpha.drv-0/source/lib/NGT/Index.h:931:18: note: hidden overloaded virtual function 'NGT::GraphIndex::verify' declared here: different number of parameters (2 vs 3)                                                                                                                                         virtual bool verify(std::vector<uint8_t> &status, bool info)                                                                                                                                             ^                                                                                                                                                                          In file included from /private/var/folders/r4/k85s52jx3555ckj0wty615s00000gp/T/nix-build-NGT-v1.12.3-alpha.drv-0/source/bin/ngtq/ngtq.cpp:17:                                               In file included from /private/var/folders/r4/k85s52jx3555ckj0wty615s00000gp/T/nix-build-NGT-v1.12.3-alpha.drv-0/source/lib/NGT/NGTQ/Command.h:17:                                          /private/var/folders/r4/k85s52jx3555ckj0wty615s00000gp/T/nix-build-NGT-v1.12.3-alpha.drv-0/source/lib/NGT/NGTQ/Quantizer.h:534:7: error: unknown type name '__m128'
      __m128 sum = _mm_setzero_ps();
      ^
/private/var/folders/r4/k85s52jx3555ckj0wty615s00000gp/T/nix-build-NGT-v1.12.3-alpha.drv-0/source/lib/NGT/NGTQ/Quantizer.h:534:20: error: use of undeclared identifier '_mm_setzero_ps'
      __m128 sum = _mm_setzero_ps();
                   ^
/private/var/folders/r4/k85s52jx3555ckj0wty615s00000gp/T/nix-build-NGT-v1.12.3-alpha.drv-0/source/lib/NGT/NGTQ/Quantizer.h:536:2: error: unknown type name '__m128i'
        __m128i x1 = _mm_cvtepu8_epi32(*(__m128i const*)optr);
        ^
/private/var/folders/r4/k85s52jx3555ckj0wty615s00000gp/T/nix-build-NGT-v1.12.3-alpha.drv-0/source/lib/NGT/NGTQ/Quantizer.h:536:35: error: use of undeclared identifier '__m128i'
        __m128i x1 = _mm_cvtepu8_epi32(*(__m128i const*)optr);
                                         ^
/private/var/folders/r4/k85s52jx3555ckj0wty615s00000gp/T/nix-build-NGT-v1.12.3-alpha.drv-0/source/lib/NGT/NGTQ/Quantizer.h:537:2: error: unknown type name '__m128i'
        __m128i x2 = _mm_cvtepu8_epi32(*(__m128i const*)gcptr);
        ^
/private/var/folders/r4/k85s52jx3555ckj0wty615s00000gp/T/nix-build-NGT-v1.12.3-alpha.drv-0/source/lib/NGT/NGTQ/Quantizer.h:537:35: error: use of undeclared identifier '__m128i'
        __m128i x2 = _mm_cvtepu8_epi32(*(__m128i const*)gcptr);
                                         ^
/private/var/folders/r4/k85s52jx3555ckj0wty615s00000gp/T/nix-build-NGT-v1.12.3-alpha.drv-0/source/lib/NGT/NGTQ/Quantizer.h:539:2: error: unknown type name '__m128'
        __m128 sub = _mm_sub_ps(_mm_cvtepi32_ps(x1), *(__m128 const*)lcptr);
        ^
/private/var/folders/r4/k85s52jx3555ckj0wty615s00000gp/T/nix-build-NGT-v1.12.3-alpha.drv-0/source/lib/NGT/NGTQ/Quantizer.h:539:49: error: use of undeclared identifier '__m128'
        __m128 sub = _mm_sub_ps(_mm_cvtepi32_ps(x1), *(__m128 const*)lcptr);
                                                       ^
7 warnings generated.
[ 76%] Linking CXX executable l2-uint8
8 warnings and 8 errors generated.
make[2]: *** [bin/ngtq/CMakeFiles/ngtq_exe.dir/build.make:82: bin/ngtq/CMakeFiles/ngtq_exe.dir/ngtq.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:425: bin/ngtq/CMakeFiles/ngtq_exe.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
```
