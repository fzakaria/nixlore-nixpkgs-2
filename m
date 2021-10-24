From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rust: find nested packages in git repositories
Date: Sun, 24 Oct 2021 22:51:01 +0000
Message-ID: <142699.c950409115@nixpkgs.nixlore.dev>
In-Reply-To: <142699@nixpkgs.nixlore.dev>
References: <142699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142699#issuecomment-950409115
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test fails on macos 10.15:
```
running: "/nix/store/s5yid9p7xgdn2bnh6yys2817y1a71jpr-clang-wrapper-7.1.0/bin/cc" "-O3" "-ffunction-sections" "-fdata-sections" "-fPIC" "-m64" "-arch" "x86_64" "-I" "/private/tmp/nix-build-git-dependency-rev-non-workspace-nested-crate-0.1.0.drv-0/git-dependency-rev-non-workspace-nested-crate/target/x86_64-apple-darwin/release/build/libgit2-sys-0daeab34138c53c0/out/include" "-I" "libgit2/src" "-I" "libgit2/deps/http-parser" "-I" "libgit2/deps/pcre" "-I" "/private/tmp/nix-build-git-dependency-rev-non-workspace-nested-crate-0.1.0.drv-0/git-dependency-rev-non-workspace-nested-crate/target/x86_64-apple-darwin/release/build/libssh2-sys-23ff351112efb397/out/include" "-I" "/private/tmp/nix-build-git-dependency-rev-non-workspace-nested-crate-0.1.0.drv-0/git-dependency-rev-non-workspace-nested-crate/target/x86_64-apple-darwin/release/build/libz-sys-b4adeaa667061859/out/include" "-fvisibility=hidden" "-DGIT_REGEX_BUILTIN=1" "-DHAVE_STDINT_H=1" "-DHAVE_MEMMOVE=1" "-DNO_RECURSE=1" "-DNEWLINE=10" "-DPOSIX_MALLOC_THRESHOLD=10" "-DLINK_SIZE=2" "-DPARENS_NEST_LIMIT=250" "-DMATCH_LIMIT=10000000" "-DMATCH_LIMIT_RECURSION=MATCH_LIMIT" "-DMAX_NAME_SIZE=32" "-DMAX_NAME_COUNT=10000" "-DSHA1DC_NO_STANDARD_INCLUDES=1" "-DSHA1DC_CUSTOM_INCLUDE_SHA1_C=\"common.h\"" "-DSHA1DC_CUSTOM_INCLUDE_UBC_CHECK_C=\"common.h\"" "-o" "/private/tmp/nix-build-git-dependency-rev-non-workspace-nested-crate-0.1.0.drv-0/git-dependency-rev-non-workspace-nested-crate/target/x86_64-apple-darwin/release/build/libgit2-sys-0daeab34138c53c0/out/build/libgit2/src/streams/stransport.o" "-c" "libgit2/src/streams/stransport.c"
  cargo:warning=libgit2/src/streams/stransport.c:13:10: fatal error: 'Security/SecureTransport.h' file not found
  cargo:warning=#include <Security/SecureTransport.h>
  cargo:warning=         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
  cargo:warning=1 error generated.
  exit status: 1
```
