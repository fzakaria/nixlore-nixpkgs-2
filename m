From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Disable MEMPROF on aarch64+musl
Date: Mon, 27 Dec 2021 07:08:05 +0000
Message-ID: <152323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152323
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if either of SANITIZER, XRAY or MEMPROF is enabled, we may see
```
[  4%] Building CXX object lib/sanitizer_common/CMakeFiles/RTSanitizerCommonNoHooks.aarch64.dir/sanitizer_linux.cpp.o
/build/source/compiler-rt/lib/sanitizer_common/sanitizer_linux.cpp: In function 'bool __sanitizer::Aarch64GetESR(ucontext_t*, __sanitizer::u64*)':
/build/source/compiler-rt/lib/sanitizer_common/sanitizer_linux.cpp:1814:35: error: cannot convert 'long double*' to '__sanitizer::u8*' {aka 'unsigned char*'} in initialization
 1814 |   u8 *aux = ucontext->uc_mcontext.__reserved;
      |             ~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~
      |                                   |
      |                                   long double*
```

during the build as we are trying to build sanitizer_common files.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/152323
base-commit: 8d2ea10d45dde9b06c108cd509b823c07b71b4da
