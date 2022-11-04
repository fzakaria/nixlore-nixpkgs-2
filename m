From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CockroachDB: 20.1.8 -> {20.2.18, 21.1.13, 21.2.4}
Date: Fri, 04 Nov 2022 10:45:27 +0000
Message-ID: <152626.c1303247623@nixpkgs.nixlore.dev>
In-Reply-To: <152626@nixpkgs.nixlore.dev>
References: <152626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152626#issuecomment-1303247623
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rain we tried to build with your patch, but it didn't work with `nix-build . -A cockroachdb_21_1`:

```
[...]
make protobufjs-cli-fix-deps
make[1]: Entering directory '/build/go/src/github.com/cockroachdb/cockroach'
sh: line 1: ps: command not found
Running make with -j12
GOPATH set to /build/go
which: no ccache in (/build/go/src/github.com/cockroachdb/cockroach/bin:/nix/store/wy3nidvssv59q0yrxcmn8wyjk9xk6bxz-go-1.18.5/bin:/nix/store/rqabgfsx9hs3imzvgcnldjsa9zbdaasp-yarn-1.22.19/bin:/nix/store/lkpq4lvgjvcm2sb8lpwccjfj3v7hd5yj-git-2.37.2/bin:/nix/store/xjg2fzw513iig1cghd4mvcq5fh2cyv4y-cmake-3.24.0/bin:/nix/store/x167mv1qdkmk1s4mw1kb56s3rfw1ff9h-xz-5.2.5-bin/bin:/nix/store/5a1dvjmgdxcm6jp10s0xxic3n0q3d4rl-which-2.21/bin:/nix/store/8wawpsramclcwsdyd9b4zwz56kz8j42d-autoconf-2.71/bin:/nix/store/zwd4xhxsklsqsqn5vgz4zdw33wkmiw77-patchelf-0.15.0/bin:/nix/store/n95cd4q1dqzdvsiy1hmrkx9shwi3n4sh-gcc-wrapper-11.3.0/bin:/nix/store/8rx9i9c5lh5rmz31y6ndh7j3nslnk8cp-gcc-11.3.0/bin:/nix/store/kjknajcldbcfwz92lq92njk5b52y5vzv-glibc-2.35-163-bin/bin:/nix/store/mj6wiv9gbbydh06x2i4fl5a9ksdck7c5-coreutils-9.1/bin:/nix/store/n73cfcbgf1bs3rvcp8bgcfgi9dr5bbgc-binutils-wrapper-2.38/bin:/nix/store/frriydwnf7v3dpayy5a6ki00qsp95iiy-binutils-2.38/bin:/nix/store/mj6wiv9gbbydh06x2i4fl5a9ksdck7c5-coreutils-9.1/bin:/nix/store/nqwkgzay3m6ynr4qz42ypx576s7ckp24-findutils-4.9.0/bin:/nix/store/kdjh27abb5zqy267vh4jyg5hifkgls04-diffutils-3.8/bin:/nix/store/n62963g6w2fj8hnka006wycqwx9pqw5q-gnused-4.8/bin:/nix/store/zpjn33mx0pbfc71ddfi9sc8pdfqrsh8z-gnugrep-3.7/bin:/nix/store/7rd34k5jnjwhpk7i9dwjc9xd93psp4gg-gawk-5.1.1/bin:/nix/store/a9g8ybypk5a7id2w733zysimy7iflrqx-gnutar-1.34/bin:/nix/store/j19qj61afxq0bvw2m2pdzhxbwwmbhsqw-gzip-1.12/bin:/nix/store/fkwmqzinrwwj56ch0zn2lzsbpn16am1s-bzip2-1.0.8-bin/bin:/nix/store/3nb49dj29gxmbmbx9r7a5l4sqcxclhgk-gnumake-4.3/bin:/nix/store/1b9p07z77phvv2hf6gm9f28syp39f1ag-bash-5.1-p16/bin:/nix/store/vd6dg2052y5vmfknb7pv9zr1n1pp58yb-patch-2.7.6/bin:/nix/store/x167mv1qdkmk1s4mw1kb56s3rfw1ff9h-xz-5.2.5-bin/bin:/nix/store/j752yi6l87bfdblcxjcpisn6ynb7izw7-file-5.42/bin)
Warning: 'ccache' not found, consider installing it for faster builds
which: no bazel in (/build/go/src/github.com/cockroachdb/cockroach/bin:/nix/store/wy3nidvssv59q0yrxcmn8wyjk9xk6bxz-go-1.18.5/bin:/nix/store/rqabgfsx9hs3imzvgcnldjsa9zbdaasp-yarn-1.22.19/bin:/nix/store/lkpq4lvgjvcm2sb8lpwccjfj3v7hd5yj-git-2.37.2/bin:/nix/store/xjg2fzw513iig1cghd4mvcq5fh2cyv4y-cmake-3.24.0/bin:/nix/store/x167mv1qdkmk1s4mw1kb56s3rfw1ff9h-xz-5.2.5-bin/bin:/nix/store/5a1dvjmgdxcm6jp10s0xxic3n0q3d4rl-which-2.21/bin:/nix/store/8wawpsramclcwsdyd9b4zwz56kz8j42d-autoconf-2.71/bin:/nix/store/zwd4xhxsklsqsqn5vgz4zdw33wkmiw77-patchelf-0.15.0/bin:/nix/store/n95cd4q1dqzdvsiy1hmrkx9shwi3n4sh-gcc-wrapper-11.3.0/bin:/nix/store/8rx9i9c5lh5rmz31y6ndh7j3nslnk8cp-gcc-11.3.0/bin:/nix/store/kjknajcldbcfwz92lq92njk5b52y5vzv-glibc-2.35-163-bin/bin:/nix/store/mj6wiv9gbbydh06x2i4fl5a9ksdck7c5-coreutils-9.1/bin:/nix/store/n73cfcbgf1bs3rvcp8bgcfgi9dr5bbgc-binutils-wrapper-2.38/bin:/nix/store/frriydwnf7v3dpayy5a6ki00qsp95iiy-binutils-2.38/bin:/nix/store/mj6wiv9gbbydh06x2i4fl5a9ksdck7c5-coreutils-9.1/bin:/nix/store/nqwkgzay3m6ynr4qz42ypx576s7ckp24-findutils-4.9.0/bin:/nix/store/kdjh27abb5zqy267vh4jyg5hifkgls04-diffutils-3.8/bin:/nix/store/n62963g6w2fj8hnka006wycqwx9pqw5q-gnused-4.8/bin:/nix/store/zpjn33mx0pbfc71ddfi9sc8pdfqrsh8z-gnugrep-3.7/bin:/nix/store/7rd34k5jnjwhpk7i9dwjc9xd93psp4gg-gawk-5.1.1/bin:/nix/store/a9g8ybypk5a7id2w733zysimy7iflrqx-gnutar-1.34/bin:/nix/store/j19qj61afxq0bvw2m2pdzhxbwwmbhsqw-gzip-1.12/bin:/nix/store/fkwmqzinrwwj56ch0zn2lzsbpn16am1s-bzip2-1.0.8-bin/bin:/nix/store/3nb49dj29gxmbmbx9r7a5l4sqcxclhgk-gnumake-4.3/bin:/nix/store/1b9p07z77phvv2hf6gm9f28syp39f1ag-bash-5.1-p16/bin:/nix/store/vd6dg2052y5vmfknb7pv9zr1n1pp58yb-patch-2.7.6/bin:/nix/store/x167mv1qdkmk1s4mw1kb56s3rfw1ff9h-xz-5.2.5-bin/bin:/nix/store/j752yi6l87bfdblcxjcpisn6ynb7izw7-file-5.42/bin)
Warning: 'bazel' not found (`brew install bazel` for macs)
make[1]: warning: -j12 forced in makefile: resetting jobserver mode.
-- Looking for include file sys/types.h - found
-- Looking for include file unistd.h
github.com/gogo/protobuf/protoc-gen-gogo/descriptor
fatal: not a git repository (or any of the parent directories): .git
# Prevent ProtobufJS from trying to install its own packages because a) the
# the feature is buggy, and b) it introduces an unnecessary dependency on NPM.
# See: https://github.com/dcodeIO/protobuf.js/issues/716.
# We additionally pin the dependencies by linking in a lock file for
# reproducable builds.
build/node-run.sh pkg/ui/bin/gen-protobuf-cli-deps.js > pkg/ui/node_modules/protobufjs/cli/package.json
make[1]: *** [Makefile:365: protobufjs-cli-fix-deps] Error 126
make[1]: Leaving directory '/build/go/src/github.com/cockroachdb/cockroach'
make: *** [Makefile:378: pkg/ui/yarn.protobuf.installed] Error 2
build/node-run.sh: pkg/ui/bin/gen-protobuf-cli-deps.js: /usr/bin/env: bad interpreter: No such file or directory
-- Looking for include file unistd.h - found
-- Looking for 4 include files stdlib.h, ..., float.h
-- Looking for 4 include files stdlib.h, ..., float.h - found
-- Looking for localeconv
google.golang.org/protobuf/internal/filetype
github.com/mwitkow/go-proto-validators
google.golang.org/protobuf/runtime/protoimpl
-- Looking for localeconv - found
-- Looking for ceil in m
google.golang.org/protobuf/types/known/durationpb
google.golang.org/protobuf/types/known/timestamppb
google.golang.org/protobuf/types/descriptorpb
github.com/golang/protobuf/proto
github.com/golang/protobuf/ptypes/timestamp
github.com/golang/protobuf/ptypes/duration
honnef.co/go/tools/functions
honnef.co/go/tools/internal/passes/buildir
honnef.co/go/tools/ir/irutil
honnef.co/go/tools/facts
-- Looking for ceil in m - found
CMake Deprecation Warning at cmake/policies.cmake:2 (cmake_policy):
  The OLD behavior for policy CMP0022 will be removed from a future version
  of CMake.

  The cmake-policies(7) manual explains that the OLD behaviors of all
  policies are deprecated and that a policy should be set to OLD only under
  specific short-term circumstances.  Projects should be ported to the NEW
  behavior and not rely on setting a policy to OLD.
Call Stack (most recent call first):
  CMakeLists.txt:44 (include)


-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
honnef.co/go/tools/lint
github.com/golang/protobuf/protoc-gen-go/descriptor
google.golang.org/protobuf/types/pluginpb
github.com/golang/protobuf/jsonpb
google.golang.org/genproto/googleapis/api/annotations
github.com/pseudomuto/protoc-gen-doc/extensions/validator_field
github.com/envoyproxy/protoc-gen-validate/validate
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE  
-- Performing Test HAVE_PTHREAD_MUTEX_RECURSIVE
github.com/golang/protobuf/protoc-gen-go/plugin
github.com/grpc-ecosystem/grpc-gateway/codegenerator
github.com/pseudomuto/protokit
honnef.co/go/tools/lint/lintutil/format
honnef.co/go/tools/code
honnef.co/go/tools/pattern
honnef.co/go/tools/report
github.com/pseudomuto/protoc-gen-doc/extensions/google_api_http
honnef.co/go/tools/lint/lintutil
github.com/grpc-ecosystem/grpc-gateway/protoc-gen-grpc-gateway/descriptor
-- Performing Test HAVE_PTHREAD_MUTEX_RECURSIVE - Success
-- PROJ_PLATFORM_NAME                       = x64 
-- PROJ_COMPILER_NAME                       = gcc-11.3.0 
-- PROJ4_TESTS                              = ON 
-- 
honnef.co/go/tools/unused
-- Configuring proj library: 
-- 
-- JNI_SUPPORT                              = OFF 
-- PROJ_CORE_TARGET                         = proj 
-- PROJ_CORE_TARGET_OUTPUT_NAME             = proj 
-- PROJ_LIBRARY_TYPE                        = STATIC 
-- PROJ_LIBRARIES                           = proj 
-- Configuring done
github.com/pseudomuto/protoc-gen-doc
github.com/pseudomuto/protoc-gen-doc/extensions/envoyproxy_validate
-- Generating done
-- Build files have been written to: /build/go/native/x86_64-unknown-linux-gnu/proj
github.com/grpc-ecosystem/grpc-gateway/protoc-gen-grpc-gateway/generator
github.com/grpc-ecosystem/grpc-gateway/protoc-gen-grpc-gateway/internal/gengateway
github.com/pseudomuto/protoc-gen-doc/extensions/lyft_validate
github.com/pseudomuto/protoc-gen-doc/cmd/protoc-gen-doc
github.com/grpc-ecosystem/grpc-gateway/protoc-gen-grpc-gateway
honnef.co/go/tools/edit
honnef.co/go/tools/lint/lintdsl
honnef.co/go/tools/internal/sharedcheck
honnef.co/go/tools/stylecheck
honnef.co/go/tools/simple
honnef.co/go/tools/staticcheck
honnef.co/go/tools/cmd/staticcheck
touch bin/.bootstrap
```

There are several things here that might be errors, but I don't know which are:

* `sh: line 1: ps: command not found`
* `Warning: 'ccache' not found, consider installing it for faster builds`
* `Warning: 'bazel' not found (`brew install bazel` for macs)`
* `fatal: not a git repository (or any of the parent directories): .git`
* `build/node-run.sh: pkg/ui/bin/gen-protobuf-cli-deps.js: /usr/bin/env: bad interpreter: No such file or directory`

The first error is strange: Why would `ps` be needed at compile time?
I don't understand the last error. _What_ isn't a git repository here?
