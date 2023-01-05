From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unifi: fix mongodb to a stable version
Date: Thu, 05 Jan 2023 15:05:03 +0000
Message-ID: <209175.c1372333791@nixpkgs.nixlore.dev>
In-Reply-To: <209175@nixpkgs.nixlore.dev>
References: <209175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209175#issuecomment-1372333791
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Et7f3:
```
nix-build -A mongodb-4_0
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/ch9kcyr1v5z9kj3qpmy9jzgqwd05m2fi-mongodb-src-r4.0.27.tar.gz
source root is mongodb-src-r4.0.27
setting SOURCE_DATE_EPOCH to timestamp 1631253335 of file mongodb-src-r4.0.27/version.json
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
applying patch /nix/store/ygad2gpzi62f9zxm7hdj82p35hxxigy8-forget-build-dependencies.patch
patching file site_scons/mongo/generators.py
applying patch /nix/store/bgmpav4688hqjxpzxfwdm6mk4vfdsndn-mozjs-45_fix-3-byte-opcode.patch
patching file src/third_party/mozjs-45/extract/js/src/jit/x86-shared/Encoding-x86-shared.h
Hunk #1 succeeded at 239 (offset -71 lines).
applying patch /nix/store/zhv8ww10b7c0v770s0j7akpy6nh2h98b-mongodb-4.0-glibc-2.34.patch
patching file src/mongo/stdx/thread.h
patch unexpectedly ends in middle of line
Hunk #1 succeeded at 103 with fuzz 1.
applying patch /nix/store/pmzplzw7nd78jrc3wf9y2jdarww58q6y-mongodb-4.4.1-gcc11.patch
patching file src/mongo/db/exec/plan_stats.h
Hunk #1 succeeded at 34 with fuzz 2 (offset 1 line).
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
build flags: -j8 --release --ssl --wiredtiger=on --js-engine=mozjs --use-sasl-client --disable-warnings-as-errors VARIANT_DIR=nixos --use-system-boost --use-system-pcre --use-system-snappy --use-system-yaml --use-system-zlib --use-system-tcmalloc CC=gcc CXX=g++ --prefix=/nix/store/3zvbmhk4jd95bs52qb6yl1hxmbn1bvkc-mongodb-4.0.27
scons: Reading SConscript files ...
Mkdir("build/scons")
scons version: 3.1.2
python version: 2 7 18 'final' 0
Checking whether the C compiler works... yes
Checking whether the C++ compiler works... yes
Checking that the C++ compiler can link a C++ program... yes
Checking if C++ compiler "g++" is GCC... yes
Checking if C compiler "gcc" is GCC... yes
Detected a x86_64 processor
Checking if target OS linux is supported by the toolchain... yes
Checking if C compiler is GCC 5.3.0 or newer...yes
Checking if C++ compiler is GCC 5.3.0 or newer...yes
Checking if C compiler supports -Wno-unused-local-typedefs... yes
Checking if C compiler supports -Wno-unused-function... yes
Checking if C compiler supports -Wno-unused-private-field... no
Checking if C compiler supports -Wno-deprecated-declarations... yes
Checking if C compiler supports -Wno-tautological-constant-out-of-range-compare... no
Checking if C compiler supports -Wno-tautological-constant-compare... no
Checking if C compiler supports -Wno-tautological-unsigned-zero-compare... no
Checking if C compiler supports -Wno-tautological-unsigned-enum-zero-compare... no
Checking if C compiler supports -Wno-unused-const-variable... yes
Checking if C compiler supports -Wno-unused-but-set-variable... yes
Checking if C compiler supports -Wno-missing-braces... yes
Checking if C compiler supports -Wno-inconsistent-missing-override... no
Checking if C compiler supports -Wno-potentially-evaluated-expression... no
Checking if C++ compiler supports -Wpessimizing-move... yes
Checking if C++ compiler supports -Wredundant-move... yes
Checking if C++ compiler supports -Wno-maybe-uninitialized... yes
Checking if C++ compiler supports -Wno-undefined-var-template... no
Checking if C++ compiler supports -Wno-instantiation-after-specialization... no
Checking if C compiler supports -Wno-unused-lambda-capture... no
Checking if C compiler supports -Wno-exceptions... yes
Checking -Wnon-virtual-dtor for false positives... no
Checking if C compiler supports -fstack-protector-strong... yes
Checking if we are using libstdc++... yes
Checking if C++ compiler supports -std=c++14... yes
Checking if C compiler supports -std=c11... yes
WARNING: System versions of C++ libraries must be compiled with C++14 support
Checking for C++14... yes
Checking for memset_s... no
Checking for C function strnlen()... yes
Checking for libstdc++ 5.3.0 or better... yes
Checking if we are on a POSIX system... yes
Checking if the POSIX monotonic clock is supported... yes
Checking off_t is 8 bytes... yes
Checking if linker supports -fuse-ld=gold... yes
Checking if linker supports -Wl,--build-id... yes
Checking if linker supports -Wl,--hash-style=gnu... yes
Checking if linker supports -Wl,-z,noexecstack... yes
Checking if linker supports -Wl,--warn-execstack... yes
Checking if linker supports -Wl,-z,relro... yes
Checking for glibc with non-broken _FORTIFY_SOURCE...yes
Checking if C compiler supports -fno-builtin-memcmp... yes
Checking for storage class thread_local yes
Checking for C++14 std::enable_if_t support...yes
Checking for C++14 std::make_unique support... yes
Checking if pthread_setname_np is supported... yes
Checking for SSLeay_version(0) in C library crypto... yes
Checking for SSL_version(NULL) in C library ssl... yes
Checking that linking to OpenSSL works...yes
Checking whether FIPS_mode_set is declared... no
Checking whether d2i_ASN1_SEQUENCE_ANY is declared... yes
Checking if SSL_[CTX_]_set_ecdh_auto is supported... yes
Using SSL Provider: openssl
Checking for curl_global_init(0) in C library curl... yes
Checking for C library pcre... yes
Checking for C library pcrecpp... yes
Checking for C library snappy... yes
Checking for C library z... yes
Checking for C library yaml-cpp... yes
Checking for C++ header file boost/filesystem/operations.hpp... yes
Checking if system boost version is 1.49 or newer...yes
Checking for C++ library boost_filesystem-mt... no
Checking for C++ library boost_filesystem... yes
Checking for C++ library boost_program_options-mt... no
Checking for C++ library boost_program_options... yes
Checking for C++ library boost_system-mt... no
Checking for C++ library boost_system... yes
Checking for C++ library boost_iostreams-mt... no
Checking for C++ library boost_iostreams... yes
Checking for C library rt... yes
Checking for C library dl... yes
Checking for C++ header file execinfo.h... yes
Checking whether backtrace is declared... yes
Checking whether backtrace_symbols is declared... yes
Checking whether backtrace_symbols_fd is declared... yes
Checking for C library pcap... yes
Checking for sasl_version_info(0, 0, 0, 0, 0, 0) in C library sasl2... yes
Checking for C library tcmalloc... yes
Checking if std::atomic<int64_t> works... yes
Checking if std::atomic<uint64_t> works... yes
Checking if std::atomic<int32_t> works... yes
Checking if std::atomic<uint32_t> works... yes
Checking for extended alignment 64 for concurrency types... yes
Checking for mongoc_get_major_version() in C library mongoc-1.0... no
*** Run 'pip2 install --user regex' to speed up error code checking
Checking for C function fallocate()... yes
Checking for C function sync_file_range()... yes
Checking for C header file x86intrin.h... yes
Checking for C header file arm_neon.h... no
scons: done reading SConscript files.
scons: Building targets ...
/nix/store/85ah4a0cgqzwm4llccyk9mh3lhxwi0xj-python-2.7.18.5/bin/python src/mongo/base/generate_error_codes.py src/mongo/base/error_codes.err src/mongo/base/error_codes.tpl.h=build/nixos/mongo/base/error_codes.h src/mongo/base/error_codes.tpl.cpp=build/nixos/mongo/base/error_codes.cpp
Creating 'build/nixos/mongo/config.h'
Compiling build/nixos/third_party/icu4c-57.1/source/i18n/sharedbreakiterator.o
Traceback (most recent call last):
  File "buildscripts/idl/idlc.py", line 38, in <module>
    import idl.compiler
  File "/build/mongodb-src-r4.0.27/buildscripts/idl/idl/compiler.py", line 42, in <module>
    from . import binder
  File "/build/mongodb-src-r4.0.27/buildscripts/idl/idl/binder.py", line 36, in <module>
    from . import ast
  File "/build/mongodb-src-r4.0.27/buildscripts/idl/idl/ast.py", line 42, in <module>
    from . import errors
  File "/build/mongodb-src-r4.0.27/buildscripts/idl/idl/errors.py", line 41, in <module>
    from yaml import nodes
ImportError: No module named yaml
scons: *** [build/nixos/mongo/db/s/config/sharding_catalog_manager_database_operations.o] CalledProcessError : Command '['/nix/store/85ah4a0cgqzwm4llccyk9mh3lhxwi0xj-python-2.7.18.5/bin/python', 'buildscripts/idl/idlc.py', '--include', 'src', 'src/mongo/s/database_version.idl', '--write-dependencies']' returned non-zero exit status 1
scons: building terminated because of errors.
build/nixos/mongo/db/s/config/sharding_catalog_manager_database_operations.o failed: CalledProcessError : Command '['/nix/store/85ah4a0cgqzwm4llccyk9mh3lhxwi0xj-python-2.7.18.5/bin/python', 'buildscripts/idl/idlc.py', '--include', 'src', 'src/mongo/s/database_version.idl', '--write-dependencies']' returned non-zero exit status 1
```
