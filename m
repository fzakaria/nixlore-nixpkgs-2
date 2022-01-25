From: "kubukoz" <kubukoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix: 2.5.1 -> 2.6.0
Date: Tue, 25 Jan 2022 16:36:34 +0000
Message-ID: <156648.c1021382007@nixpkgs.nixlore.dev>
In-Reply-To: <156648@nixpkgs.nixlore.dev>
References: <156648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156648#issuecomment-1021382007
X-GitHub-Login: kubukoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't build on aarch64-darwin:

Details
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/i3jb36g8rb5f435z39bnnpw8vazfvyyf-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "autoreconfPhase" }
autoreconfPhase
autoreconf: export WARNINGS=
autoreconf: Entering directory '.'
autoreconf: configure.ac: not using Gettext
autoreconf: running: aclocal --force 
autoreconf: configure.ac: tracing
autoreconf: configure.ac: not using Libtool
autoreconf: configure.ac: not using Intltool
autoreconf: configure.ac: not using Gtkdoc
autoreconf: running: /nix/store/12c2yf06i2wpyb7kc3xjg3a5mhdmcyqs-autoconf-2.71/bin/autoconf --force
configure.ac:1: warning: AC_INIT: not a literal: "m4_esyscmd(bash -c "echo -n $(cat ./.version)$VERSION_SUFFIX")"
autoreconf: running: /nix/store/12c2yf06i2wpyb7kc3xjg3a5mhdmcyqs-autoconf-2.71/bin/autoheader --force
autoreconf: configure.ac: not using Automake
autoreconf: Leaving directory '.'
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
updateAutotoolsGnuConfigScriptsPhase
Updating Autotools / GNU config script to a newer upstream version: ./config/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./config/config.guess
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
configure flags: --prefix=/nix/store/9k03a6pqd74pylgiyn61liqkis77idcm-nix-2.6.0 --bindir=/nix/store/9k03a6pqd74pylgiyn61liqkis77idcm-nix-2.6.0/bin --sbindir=/nix/store/9k03a6pqd74pylgiyn61liqkis77idcm-nix-2.6.0/sbin --includedir=/nix/store/5v9ciyqn1491hs690585zg64afgkmybr-nix-2.6.0-dev/include --oldincludedir=/nix/store/5v9ciyqn1491hs690585zg64afgkmybr-nix-2.6.0-dev/include --mandir=/nix/store/i1abbdabmrx9hd647pmiy2h61al4dywv-nix-2.6.0-man/share/man --infodir=/nix/store/9k03a6pqd74pylgiyn61liqkis77idcm-nix-2.6.0/share/info --docdir=/nix/store/2l8b038n22i5km7hfqb5w9gb3g0gvdq2-nix-2.6.0-doc/share/doc/nix --libdir=/nix/store/9k03a6pqd74pylgiyn61liqkis77idcm-nix-2.6.0/lib --libexecdir=/nix/store/9k03a6pqd74pylgiyn61liqkis77idcm-nix-2.6.0/libexec --localedir=/nix/store/9k03a6pqd74pylgiyn61liqkis77idcm-nix-2.6.0/share/locale --with-store-dir=/nix/store --localstatedir=/nix/var --sysconfdir=/etc --enable-gc --disable-seccomp-sandboxing
checking for a sed that does not truncate output... /nix/store/yr9rhaj0a5m5z5m8iw36f1vxqxr83f79-gnused-4.8/bin/sed
checking build system type... aarch64-apple-darwin21.1.0
checking host system type... aarch64-apple-darwin21.1.0
checking for the canonical Nix system name... aarch64-darwin
checking for gcc... clang
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables... 
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether the compiler supports GNU C... yes
checking whether clang accepts -g... yes
checking for clang option to enable C11 features... none needed
checking whether the compiler supports GNU C++... yes
checking whether clang++ accepts -g... yes
checking for clang++ option to enable C++11 features... none needed
checking how to run the C preprocessor... clang -E
checking for ar... ar
checking for special C compiler options needed for large files... no
checking for _FILE_OFFSET_BITS value needed for large files... no
checking for dirent.h that defines DIR... yes
checking for library containing opendir... none required
checking for struct dirent.d_type... yes
checking for pubsetbuf... yes
checking for statvfs... yes
checking for pipe2... no
checking for lutimes... yes
checking whether it is possible to create a link to a symlink... no
checking for stdio.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for strings.h... yes
checking for sys/stat.h... yes
checking for sys/types.h... yes
checking for unistd.h... yes
checking for locale... yes
checking for bash... /nix/store/lah9qd5sv9cqyqaii2rclg1mvfrwlz17-bash-5.1-p12/bin/bash
checking for flex... /nix/store/wcwyydkamnyqjvll3frqkk7d6j21ljcp-flex-2.6.4/bin/flex
checking for bison... /nix/store/npf5fcjblb59j8nzqxx6vxvsxz65zc67-bison-3.8.2/bin/bison
checking for dot... no
checking for lsof... lsof
checking for jq... /nix/store/6wgsr2i31gpf1c04gcrw16ap592vf6ng-jq-1.6-bin/bin/jq
checking for boostlib >= 1.66 (106600)... yes
checking whether -latomic is needed... no
checking pkg-config is at least version 0.9.0... yes
checking for libcrypto... yes
checking for libarchive >= 3.1.2... yes
checking for sqlite3 >= 3.6.19... yes
checking for libcurl... yes
checking for libeditline... yes
checking for libsodium... yes
checking for libbrotlienc libbrotlidec... yes
checking for aws/s3/S3Client.h... yes
checking for bdw-gc... yes
checking for gtest_main... yes
checking for lowdown >= 0.8.0... yes
checking for setresuid... no
checking for setreuid... yes
checking for lchown... yes
checking for strsignal... yes
checking for posix_fallocate... no
checking for sysconf... yes
configure: creating ./config.status
config.status: creating config.h
@nix { "action": "setPhase", "phase": "buildPhase" }
building
build flags: -j10 -l10 SHELL=/nix/store/lah9qd5sv9cqyqaii2rclg1mvfrwlz17-bash-5.1-p12/bin/bash profiledir=\$\(out\)/etc/profile.d
  GEN    Makefile.config
  GEN    src/libexpr/parser-tab.hh
  GEN    src/libexpr/lexer-tab.cc
  GEN    src/libexpr/parser-tab.cc
  GEN    src/libexpr/lexer-tab.hh
  GEN    src/nix/get-env.sh.gen.hh
  GEN    src/nix-channel/unpack-channel.nix.gen.hh
  GEN    doc/manual/generate-manpage.nix.gen.hh
  GEN    src/libexpr/flake/call-flake.nix.gen.hh
  GEN    doc/manual/utils.nix.gen.hh
  GEN    src/nix-env/buildenv.nix.gen.hh
  GEN    src/libexpr/imported-drv-to-derivation.nix.gen.hh
  GEN    src/libexpr/fetchurl.nix.gen.hh
  GEN    src/libexpr/primops/derivation.nix.gen.hh
  CXX    src/libutil/args.o
  CXX    src/libutil/compression.o
  CXX    src/libutil/archive.o
  CXX    src/libutil/config.o
  CXX    src/libutil/compute-levels.o
  CXX    src/libutil/error.o
src/libexpr/lexer.l:299: warning, -s option given but default rule can be matched
src/libexpr/lexer.l:299: warning, -s option given but default rule can be matched
  CXX    src/libutil/experimental-features.o
  CXX    src/libutil/fmt.o
  CXX    src/libutil/hash.o
  CXX    src/libutil/logging.o
  CXX    src/libutil/json.o
  CXX    src/libutil/rust-ffi.o
  CXX    src/libutil/serialise.o
  CXX    src/libutil/tarfile.o
  CXX    src/libutil/thread-pool.o
  CXX    src/libutil/url.o
  CXX    src/libutil/util.o
  CXX    src/libutil/xml-writer.o
  CXX    src/libstore/binary-cache-store.o
  CXX    src/libstore/build/derivation-goal.o
  CXX    src/libstore/build/drv-output-substitution-goal.o
  CXX    src/libstore/build/entry-points.o
  CXX    src/libstore/build/goal.o
  CXX    src/libstore/build/hook-instance.o
  CXX    src/libstore/build/local-derivation-goal.o
  CXX    src/libstore/build/substitution-goal.o
  CXX    src/libstore/build/worker.o
  CXX    src/libstore/builtins/buildenv.o
  CXX    src/libstore/builtins/fetchurl.o
  CXX    src/libstore/builtins/unpack-channel.o
  CXX    src/libstore/content-address.o
  CXX    src/libstore/crypto.o
  CXX    src/libstore/daemon.o
  CXX    src/libstore/derivations.o
  CXX    src/libstore/derived-path.o
  CXX    src/libstore/dummy-store.o
  CXX    src/libstore/export-import.o
  CXX    src/libstore/filetransfer.o
  CXX    src/libstore/gc.o
  CXX    src/libstore/globals.o
  CXX    src/libstore/http-binary-cache-store.o
  CXX    src/libstore/names.o
  CXX    src/libstore/nar-accessor.o
  CXX    src/libstore/nar-info-disk-cache.o
  CXX    src/libstore/nar-info.o
  CXX    src/libstore/optimise-store.o
  CXX    src/libstore/parsed-derivations.o
  CXX    src/libstore/path-info.o
  CXX    src/libstore/misc.o
  CXX    src/libstore/machines.o
  CXX    src/libstore/path-with-outputs.o
  CXX    src/libstore/path.o
  CXX    src/libstore/lock.o
  CXX    src/libstore/pathlocks.o
  CXX    src/libstore/profiles.o
  CXX    src/libstore/realisation.o
  GEN    src/libstore/ca-specific-schema.sql.gen.hh
  CXX    src/libstore/references.o
  CXX    src/libstore/remote-fs-accessor.o
  CXX    src/libstore/remote-store.o
  GEN    src/libstore/schema.sql.gen.hh
  CXX    src/libstore/s3-binary-cache-store.o
  CXX    src/libstore/local-fs-store.o
  CXX    src/libstore/sqlite.o
  CXX    src/libstore/ssh-store.o
In file included from src/libstore/s3-binary-cache-store.cc:3:
In file included from src/libstore/s3.hh:5:
In file included from src/libutil/ref.hh:3:
In file included from /nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/memory:667:
[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/type_traits:3395:38: [0m[0;1;31merror: [0m[1mimplicit instantiation of undefined template 'std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>'[0m
    : public integral_constant<bool, __is_trivially_destructible(_Tp)> {};
[0;1;32m                                     ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/optional:538:5: [0m[0;1;30mnote: [0min instantiation of template class 'std::__1::is_trivially_destructible<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>>' requested here[0m
    is_trivially_destructible<_Tp>::value &&
[0;1;32m    ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/optional:585:15: [0m[0;1;30mnote: [0min instantiation of default argument for '__optional_move_assign_base<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>>' required here[0m
    : private __optional_move_assign_base<_Tp>
[0;1;32m              ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[0m[1msrc/libstore/s3.hh:25:36: [0m[0;1;30mnote: [0min instantiation of template class 'std::__1::optional<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>>' requested here[0m
        std::optional<std::string> data;
[0;1;32m                                   ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/iosfwd:209:32: [0m[0;1;30mnote: [0mtemplate is declared here[0m
    class _LIBCPP_TEMPLATE_VIS basic_string;
[0;1;32m                               ^
[0mIn file included from src/libstore/s3-binary-cache-store.cc:3:
In file included from src/libstore/s3.hh:5:
In file included from src/libutil/ref.hh:3:
In file included from /nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/memory:667:
[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/type_traits:3157:38: [0m[0;1;31merror: [0m[1mimplicit instantiation of undefined template 'std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>'[0m
    : public integral_constant<bool, __is_constructible(_Tp, _Args...)>
[0;1;32m                                     ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/type_traits:3212:14: [0m[0;1;30mnote: [0min instantiation of template class 'std::__1::is_constructible<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, const std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>> &>' requested here[0m
    : public is_constructible<_Tp,
[0;1;32m             ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/optional:573:5: [0m[0;1;30mnote: [0min instantiation of template class 'std::__1::is_copy_constructible<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>>' requested here[0m
    is_copy_constructible<_Tp>::value,
[0;1;32m    ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/optional:586:15: [0m[0;1;30mnote: [0min instantiation of template type alias '__optional_sfinae_ctor_base_t' requested here[0m
    , private __optional_sfinae_ctor_base_t<_Tp>
[0;1;32m              ^
[0m[1msrc/libstore/s3.hh:25:36: [0m[0;1;30mnote: [0min instantiation of template class 'std::__1::optional<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>>' requested here[0m
        std::optional<std::string> data;
[0;1;32m                                   ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/iosfwd:209:32: [0m[0;1;30mnote: [0mtemplate is declared here[0m
    class _LIBCPP_TEMPLATE_VIS basic_string;
[0;1;32m                               ^
[0mIn file included from src/libstore/s3-binary-cache-store.cc:3:
In file included from src/libstore/s3.hh:5:
In file included from src/libutil/ref.hh:3:
In file included from /nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/memory:667:
[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/type_traits:3157:38: [0m[0;1;31merror: [0m[1mimplicit instantiation of undefined template 'std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>'[0m
    : public integral_constant<bool, __is_constructible(_Tp, _Args...)>
[0;1;32m                                     ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/type_traits:3225:14: [0m[0;1;30mnote: [0min instantiation of template class 'std::__1::is_constructible<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>> &&>' requested here[0m
    : public is_constructible<_Tp, typename add_rvalue_reference<_Tp>::type>
[0;1;32m             ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/optional:574:5: [0m[0;1;30mnote: [0min instantiation of template class 'std::__1::is_move_constructible<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>>' requested here[0m
    is_move_constructible<_Tp>::value
[0;1;32m    ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/optional:586:15: [0m[0;1;30mnote: [0min instantiation of template type alias '__optional_sfinae_ctor_base_t' requested here[0m
    , private __optional_sfinae_ctor_base_t<_Tp>
[0;1;32m              ^
[0m[1msrc/libstore/s3.hh:25:36: [0m[0;1;30mnote: [0min instantiation of template class 'std::__1::optional<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>>' requested here[0m
        std::optional<std::string> data;
[0;1;32m                                   ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/iosfwd:209:32: [0m[0;1;30mnote: [0mtemplate is declared here[0m
    class _LIBCPP_TEMPLATE_VIS basic_string;
[0;1;32m                               ^
[0mIn file included from src/libstore/s3-binary-cache-store.cc:3:
In file included from src/libstore/s3.hh:7:
[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/optional:538:37: [0m[0;1;31merror: [0m[1mno member named 'value' in 'std::__1::is_trivially_destructible<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>>'[0m
    is_trivially_destructible<_Tp>::value &&
[0;1;32m    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/optional:589:20: [0m[0;1;30mnote: [0min instantiation of default argument for '__optional_move_assign_base<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>>' required here[0m
    using __base = __optional_move_assign_base<_Tp>;
[0;1;32m                   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[0m[1msrc/libstore/s3.hh:25:36: [0m[0;1;30mnote: [0min instantiation of template class 'std::__1::optional<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>>' requested here[0m
        std::optional<std::string> data;
[0;1;32m                                   ^
[0mIn file included from src/libstore/s3-binary-cache-store.cc:3:
In file included from src/libstore/s3.hh:7:
[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/optional:601:5: [0m[0;1;31merror: [0m[1mstatic_assert failed due to requirement 'is_destructible_v<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>>' "instantiation of optional with a non-destructible type is ill-formed"[0m
    static_assert(is_destructible_v<value_type>,
[0;1;32m    ^             ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[0m[1msrc/libstore/s3.hh:25:36: [0m[0;1;30mnote: [0min instantiation of template class 'std::__1::optional<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>>' requested here[0m
        std::optional<std::string> data;
[0;1;32m                                   ^
[0m  CXX    src/libstore/ssh.o
In file included from src/libstore/s3-binary-cache-store.cc:3:
In file included from src/libstore/s3.hh:5:
In file included from src/libutil/ref.hh:3:
In file included from /nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/memory:677:
[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/tuple:1140:12: [0m[0;1;31merror: [0m[1mno matching constructor for initialization of 'tuple<typename __unwrap_ref_decay<const Hash &>::type, typename __unwrap_ref_decay<const basic_string<char, char_traits<char>, allocator<char>> &>::type>' (aka 'tuple<nix::Hash, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>>')[0m
    return tuple<typename __unwrap_ref_decay<_Tp>::type...>(_VSTD::forward<_Tp>(__t)...);
[0;1;32m           ^                                                ~~~~~~~~~~~~~~~~~~~~~~~~
[0m[1msrc/libstore/realisation.hh:22:5: [0m[0;1;30mnote: [0min instantiation of function template specialization 'std::__1::make_tuple<const nix::Hash &, const std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>> &>' requested here[0m
    GENERATE_CMP(DrvOutput, me->drvHash, me->outputName);
[0;1;32m    ^
[0m[1msrc/libutil/comparator.hh:30:5: [0m[0;1;30mnote: [0mexpanded from macro 'GENERATE_CMP'[0m
    GENERATE_EQUAL(args) \
[0;1;32m    ^
[0m[1msrc/libutil/comparator.hh:26:33: [0m[0;1;30mnote: [0mexpanded from macro 'GENERATE_EQUAL'[0m
#define GENERATE_EQUAL(args...) GENERATE_ONE_CMP(==, args)
[0;1;32m                                ^
[0m[1msrc/libutil/comparator.hh:21:27: [0m[0;1;30mnote: [0mexpanded from macro 'GENERATE_ONE_CMP'[0m
      auto fields1 = std::make_tuple( FIELDS ); \
[0;1;32m                          ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/tuple:674:5: [0m[0;1;30mnote: [0mcandidate template ignored: substitution failure [with _AllocArgT = nix::Hash, _Alloc = std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>]: no member named '_EnableIfImpl' in 'std::__1::_MetaBase<false>'[0m
    tuple(_AllocArgT, _Alloc const& __a)
[0;1;32m    ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/tuple:685:5: [0m[0;1;30mnote: [0mcandidate template ignored: substitution failure [with _AllocArgT = nix::Hash, _Alloc = std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>]: no member named '_EnableIfImpl' in 'std::__1::_MetaBase<false>'[0m
    tuple(_AllocArgT, _Alloc const& __a)
[0;1;32m    ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/tuple:701:5: [0m[0;1;30mnote: [0mcandidate template ignored: requirement '_CheckArgsConstructor<true, void>::__enable_implicit()' was not satisfied [with _Dummy = true][0m
    tuple(const _Tp& ... __t) _NOEXCEPT_((__all<is_nothrow_copy_constructible<_Tp>::value...>::value))
[0;1;32m    ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/tuple:719:14: [0m[0;1;30mnote: [0mcandidate template ignored: requirement '_CheckArgsConstructor<true, void>::__enable_explicit()' was not satisfied [with _Dummy = true][0m
    explicit tuple(const _Tp& ... __t) _NOEXCEPT_((__all<is_nothrow_copy_constructible<_Tp>::value...>::value))
[0;1;32m             ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/tuple:843:9: [0m[0;1;30mnote: [0mcandidate template ignored: requirement '_CheckArgsConstructor<false, void>::__enable_implicit()' was not satisfied [with _Alloc = std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, _Up = <>][0m
        tuple(allocator_arg_t, const _Alloc& __a, _Up&&... __u)
[0;1;32m        ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/tuple:863:9: [0m[0;1;30mnote: [0mcandidate template ignored: requirement '_CheckArgsConstructor<false, void>::__enable_explicit()' was not satisfied [with _Alloc = std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, _Up = <>][0m
        tuple(allocator_arg_t, const _Alloc& __a, _Up&&... __u)
[0;1;32m        ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/tuple:666:5: [0m[0;1;30mnote: [0mcandidate constructor not viable: requires 1 argument, but 2 were provided[0m
    tuple(tuple const&) = default;
[0;1;32m    ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/tuple:667:5: [0m[0;1;30mnote: [0mcandidate constructor not viable: requires 1 argument, but 2 were provided[0m
    tuple(tuple&&) = default;
[0;1;32m    ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/tuple:783:9: [0m[0;1;30mnote: [0mcandidate template ignored: requirement '_CheckArgsConstructor<true, void>::__enable_implicit() || _CheckArgsConstructor<false, void>::__enable_implicit()' was not satisfied [with _Up = <const nix::Hash &, const std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>> &>, _PackIsTuple = false][0m
        tuple(_Up&&... __u)
[0;1;32m        ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/tuple:816:9: [0m[0;1;30mnote: [0mcandidate template ignored: requirement '_CheckArgsConstructor<true, void>::__enable_explicit() || _CheckArgsConstructor<false, void>::__enable_implicit()' was not satisfied [with _Up = <const nix::Hash &, const std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>> &>][0m
        tuple(_Up&&... __u)
[0;1;32m        ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/tuple:873:9: [0m[0;1;30mnote: [0mcandidate constructor template not viable: requires single argument '__t', but 2 arguments were provided[0m
        tuple(_Tuple&& __t) _NOEXCEPT_((is_nothrow_constructible<_BaseT, _Tuple>::value))
[0;1;32m        ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/tuple:878:9: [0m[0;1;30mnote: [0mcandidate constructor template not viable: requires single argument '__t', but 2 arguments were provided[0m
        tuple(const _Tuple& __t) _NOEXCEPT_((is_nothrow_constructible<_BaseT, const _Tuple&>::value))
[0;1;32m        ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/tuple:883:9: [0m[0;1;30mnote: [0mcandidate constructor template not viable: requires single argument '__t', but 2 arguments were provided[0m
        tuple(_Tuple&& __t) _NOEXCEPT_((is_nothrow_constructible<_BaseT, _Tuple>::value))
[0;1;32m        ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/tuple:889:9: [0m[0;1;30mnote: [0mcandidate constructor template not viable: requires single argument '__t', but 2 arguments were provided[0m
        tuple(const _Tuple& __t) _NOEXCEPT_((is_nothrow_constructible<_BaseT, const _Tuple&>::value))
[0;1;32m        ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/tuple:902:9: [0m[0;1;30mnote: [0mcandidate constructor template not viable: requires 3 arguments, but 2 were provided[0m
        tuple(allocator_arg_t, const _Alloc& __a, _Tuple&& __t)
[0;1;32m        ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/tuple:916:9: [0m[0;1;30mnote: [0mcandidate constructor template not viable: requires 3 arguments, but 2 were provided[0m
        tuple(allocator_arg_t, const _Alloc& __a, _Tuple&& __t)
[0;1;32m        ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/tuple:656:5: [0m[0;1;30mnote: [0mcandidate constructor template not viable: requires 0 arguments, but 2 were provided[0m
    tuple()
[0;1;32m    ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/tuple:663:5: [0m[0;1;30mnote: [0mcandidate constructor template not viable: requires 0 arguments, but 2 were provided[0m
    tuple()
[0;1;32m    ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/tuple:737:7: [0m[0;1;30mnote: [0mcandidate constructor template not viable: requires 4 arguments, but 2 were provided[0m
      tuple(allocator_arg_t, const _Alloc& __a, const _Tp& ... __t)
[0;1;32m      ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/tuple:757:7: [0m[0;1;30mnote: [0mcandidate constructor template not viable: requires 4 arguments, but 2 were provided[0m
      tuple(allocator_arg_t, const _Alloc& __a, const _Tp& ... __t)
[0;1;32m      ^
[0mIn file included from src/libstore/s3-binary-cache-store.cc:4:
In file included from src/libstore/s3-binary-cache-store.hh:3:
In file included from src/libstore/binary-cache-store.hh:4:
In file included from src/libstore/store-api.hh:3:
[1msrc/libstore/realisation.hh:22:5: [0m[0;1;31merror: [0m[1mno matching function for call to 'make_tuple'[0m
    GENERATE_CMP(DrvOutput, me->drvHash, me->outputName);
[0;1;32m    ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[0m[1msrc/libutil/comparator.hh:30:5: [0m[0;1;30mnote: [0mexpanded from macro 'GENERATE_CMP'[0m
    GENERATE_EQUAL(args) \
[0;1;32m    ^~~~~~~~~~~~~~~~~~~~
[0m[1msrc/libutil/comparator.hh:26:33: [0m[0;1;30mnote: [0mexpanded from macro 'GENERATE_EQUAL'[0m
#define GENERATE_EQUAL(args...) GENERATE_ONE_CMP(==, args)
[0;1;32m                                ^~~~~~~~~~~~~~~~~~~~~~~~~~
[0m[1msrc/libutil/comparator.hh:23:22: [0m[0;1;30mnote: [0mexpanded from macro 'GENERATE_ONE_CMP'[0m
      auto fields2 = std::make_tuple( FIELDS ); \
[0;1;32m                     ^~~~~~~~~~~~~~~
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/tuple:1138:1: [0m[0;1;30mnote: [0mcandidate template ignored: substitution failure [with _Tp = <const nix::Hash &, const std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>> &>][0m
make_tuple(_Tp&&... __t)
[0;1;32m^
[0mIn file included from src/libstore/s3-binary-cache-store.cc:4:
In file included from src/libstore/s3-binary-cache-store.hh:3:
In file included from src/libstore/binary-cache-store.hh:4:
In file included from src/libstore/store-api.hh:3:
[1msrc/libstore/realisation.hh:22:5: [0m[0;1;31merror: [0m[1mno matching function for call to 'make_tuple'[0m
    GENERATE_CMP(DrvOutput, me->drvHash, me->outputName);
[0;1;32m    ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[0m[1msrc/libutil/comparator.hh:31:5: [0m[0;1;30mnote: [0mexpanded from macro 'GENERATE_CMP'[0m
    GENERATE_LEQ(args) \
[0;1;32m    ^~~~~~~~~~~~~~~~~~
[0m[1msrc/libutil/comparator.hh:27:31: [0m[0;1;30mnote: [0mexpanded from macro 'GENERATE_LEQ'[0m
#define GENERATE_LEQ(args...) GENERATE_ONE_CMP(<, args)
[0;1;32m                              ^~~~~~~~~~~~~~~~~~~~~~~~~
[0m[1msrc/libutil/comparator.hh:21:22: [0m[0;1;30mnote: [0mexpanded from macro 'GENERATE_ONE_CMP'[0m
      auto fields1 = std::make_tuple( FIELDS ); \
[0;1;32m                     ^~~~~~~~~~~~~~~
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/tuple:1138:1: [0m[0;1;30mnote: [0mcandidate template ignored: substitution failure [with _Tp = <const nix::Hash &, const std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>> &>][0m
make_tuple(_Tp&&... __t)
[0;1;32m^
[0mIn file included from src/libstore/s3-binary-cache-store.cc:4:
In file included from src/libstore/s3-binary-cache-store.hh:3:
In file included from src/libstore/binary-cache-store.hh:4:
In file included from src/libstore/store-api.hh:3:
[1msrc/libstore/realisation.hh:22:5: [0m[0;1;31merror: [0m[1mno matching function for call to 'make_tuple'[0m
    GENERATE_CMP(DrvOutput, me->drvHash, me->outputName);
[0;1;32m    ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[0m[1msrc/libutil/comparator.hh:31:5: [0m[0;1;30mnote: [0mexpanded from macro 'GENERATE_CMP'[0m
    GENERATE_LEQ(args) \
[0;1;32m    ^~~~~~~~~~~~~~~~~~
[0m[1msrc/libutil/comparator.hh:27:31: [0m[0;1;30mnote: [0mexpanded from macro 'GENERATE_LEQ'[0m
#define GENERATE_LEQ(args...) GENERATE_ONE_CMP(<, args)
[0;1;32m                              ^~~~~~~~~~~~~~~~~~~~~~~~~
[0m[1msrc/libutil/comparator.hh:23:22: [0m[0;1;30mnote: [0mexpanded from macro 'GENERATE_ONE_CMP'[0m
      auto fields2 = std::make_tuple( FIELDS ); \
[0;1;32m                     ^~~~~~~~~~~~~~~
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/tuple:1138:1: [0m[0;1;30mnote: [0mcandidate template ignored: substitution failure [with _Tp = <const nix::Hash &, const std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>> &>][0m
make_tuple(_Tp&&... __t)
[0;1;32m^
[0mIn file included from src/libstore/s3-binary-cache-store.cc:4:
In file included from src/libstore/s3-binary-cache-store.hh:3:
In file included from src/libstore/binary-cache-store.hh:4:
In file included from src/libstore/store-api.hh:3:
[1msrc/libstore/realisation.hh:22:5: [0m[0;1;31merror: [0m[1mno matching function for call to 'make_tuple'[0m
    GENERATE_CMP(DrvOutput, me->drvHash, me->outputName);
[0;1;32m    ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[0m[1msrc/libutil/comparator.hh:32:5: [0m[0;1;30mnote: [0mexpanded from macro 'GENERATE_CMP'[0m
    GENERATE_NEQ(args)
[0;1;32m    ^~~~~~~~~~~~~~~~~~
[0m[1msrc/libutil/comparator.hh:28:31: [0m[0;1;30mnote: [0mexpanded from macro 'GENERATE_NEQ'[0m
#define GENERATE_NEQ(args...) GENERATE_ONE_CMP(!=, args)
[0;1;32m                              ^~~~~~~~~~~~~~~~~~~~~~~~~~
[0m[1msrc/libutil/comparator.hh:21:22: [0m[0;1;30mnote: [0mexpanded from macro 'GENERATE_ONE_CMP'[0m
      auto fields1 = std::make_tuple( FIELDS ); \
[0;1;32m                     ^~~~~~~~~~~~~~~
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/tuple:1138:1: [0m[0;1;30mnote: [0mcandidate template ignored: substitution failure [with _Tp = <const nix::Hash &, const std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>> &>][0m
make_tuple(_Tp&&... __t)
[0;1;32m^
[0mIn file included from src/libstore/s3-binary-cache-store.cc:4:
In file included from src/libstore/s3-binary-cache-store.hh:3:
In file included from src/libstore/binary-cache-store.hh:4:
In file included from src/libstore/store-api.hh:3:
[1msrc/libstore/realisation.hh:22:5: [0m[0;1;31merror: [0m[1mno matching function for call to 'make_tuple'[0m
    GENERATE_CMP(DrvOutput, me->drvHash, me->outputName);
[0;1;32m    ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[0m[1msrc/libutil/comparator.hh:32:5: [0m[0;1;30mnote: [0mexpanded from macro 'GENERATE_CMP'[0m
    GENERATE_NEQ(args)
[0;1;32m    ^~~~~~~~~~~~~~~~~~
[0m[1msrc/libutil/comparator.hh:28:31: [0m[0;1;30mnote: [0mexpanded from macro 'GENERATE_NEQ'[0m
#define GENERATE_NEQ(args...) GENERATE_ONE_CMP(!=, args)
[0;1;32m                              ^~~~~~~~~~~~~~~~~~~~~~~~~~
[0m[1msrc/libutil/comparator.hh:23:22: [0m[0;1;30mnote: [0mexpanded from macro 'GENERATE_ONE_CMP'[0m
      auto fields2 = std::make_tuple( FIELDS ); \
[0;1;32m                     ^~~~~~~~~~~~~~~
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/tuple:1138:1: [0m[0;1;30mnote: [0mcandidate template ignored: substitution failure [with _Tp = <const nix::Hash &, const std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>> &>][0m
make_tuple(_Tp&&... __t)
[0;1;32m^
[0mIn file included from src/libstore/s3-binary-cache-store.cc:4:
In file included from src/libstore/s3-binary-cache-store.hh:3:
In file included from src/libstore/binary-cache-store.hh:4:
In file included from src/libstore/store-api.hh:11:
[1msrc/libstore/globals.hh:94:62: [0m[0;1;31merror: [0m[1mno member named 'value_or' in 'std::__1::optional<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>>'[0m
    Setting<std::string> storeUri{this, getEnv("NIX_REMOTE").value_or("auto"), "store",
[0;1;32m                                        ~~~~~~~~~~~~~~~~~~~~ ^
[0mIn file included from src/libstore/s3-binary-cache-store.cc:4:
In file included from src/libstore/s3-binary-cache-store.hh:3:
In file included from src/libstore/binary-cache-store.hh:4:
[1msrc/libstore/store-api.hh:728:14: [0m[0;1;31merror: [0m[1mno viable conversion from returned value of type 'const std::__1::nullopt_t' to function return type 'std::optional<std::string>' (aka 'optional<basic_string<char, char_traits<char>, allocator<char>>>')[0m
    { return std::nullopt; }
[0;1;32m             ^~~~~~~~~~~~
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/optional:584:7: [0m[0;1;30mnote: [0mcandidate constructor (the implicit copy constructor) not viable: no known conversion from 'const std::__1::nullopt_t' to 'const std::__1::optional<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>> &' for 1st argument[0m
class optional
[0;1;32m      ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/optional:584:7: [0m[0;1;30mnote: [0mcandidate constructor (the implicit move constructor) not viable: no known conversion from 'const std::__1::nullopt_t' to 'std::__1::optional<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>> &&' for 1st argument[0m
In file included from src/libstore/s3-binary-cache-store.cc:21:
In file included from /nix/store/1d5xnwqfkm8jyhsj2fvlsla3ia28hqvs-aws-sdk-cpp-1.9.121-dev/include/aws/s3/model/GetObjectRequest.h:8:
In file included from /nix/store/1d5xnwqfkm8jyhsj2fvlsla3ia28hqvs-aws-sdk-cpp-1.9.121-dev/include/aws/s3/S3Request.h:11:
[1m/nix/store/1d5xnwqfkm8jyhsj2fvlsla3ia28hqvs-aws-sdk-cpp-1.9.121-dev/include/aws/core/AmazonStreamingWebServiceRequest.h:52:28: [0m[0;1;31merror: [0m[1mno matching constructor for initialization of 'Aws::Http::HeaderValuePair' (aka 'pair<basic_string<char, char_traits<char>, allocator<char>>, basic_string<char, char_traits<char>, allocator<char>>>')[0m
            headers.insert(Aws::Http::HeaderValuePair(Aws::Http::CONTENT_TYPE_HEADER, GetContentType()));
[0;1;32m                           ^                          ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/utility:334:62: [0m[0;1;30mnote: [0mcandidate template ignored: disabled by 'enable_if' [with _Dummy = true][0m
    using _EnableB _LIBCPP_NODEBUG_TYPE = typename enable_if<_Val, bool>::type;
[0;1;32m                                                             ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/utility:334:62: [0m[0;1;30mnote: [0mcandidate template ignored: disabled by 'enable_if' [with _Dummy = true][0m
[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/utility:334:62: [0m[0;1;30mnote: [0mcandidate template ignored: disabled by 'enable_if' [with _U1 = char const (&)[], _U2 = const std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>> &][0m
[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/utility:334:62: [0m[0;1;30mnote: [0mcandidate template ignored: disabled by 'enable_if' [with _U1 = char const (&)[], _U2 = const std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>> &][0m
[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/utility:309:5: [0m[0;1;30mnote: [0mcandidate constructor not viable: requires 1 argument, but 2 were provided[0m
    pair(pair const&) = default;
[0;1;32m    ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/utility:310:5: [0m[0;1;30mnote: [0mcandidate constructor not viable: requires 1 argument, but 2 were provided[0m
    pair(pair&&) = default;
[0;1;32m    ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/utility:453:14: [0m[0;1;30mnote: [0mcandidate constructor template not viable: requires single argument '__p', but 2 arguments were provided[0m
    explicit pair(pair<_U1, _U2> const& __p)
[0;1;32m             ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/utility:462:5: [0m[0;1;30mnote: [0mcandidate constructor template not viable: requires single argument '__p', but 2 arguments were provided[0m
    pair(pair<_U1, _U2> const& __p)
[0;1;32m    ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/utility:471:14: [0m[0;1;30mnote: [0mcandidate constructor template not viable: requires single argument '__p', but 2 arguments were provided[0m
    explicit pair(pair<_U1, _U2>&&__p)
[0;1;32m             ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/utility:480:5: [0m[0;1;30mnote: [0mcandidate constructor template not viable: requires single argument '__p', but 2 arguments were provided[0m
    pair(pair<_U1, _U2>&& __p)
[0;1;32m    ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/utility:489:14: [0m[0;1;30mnote: [0mcandidate constructor template not viable: requires single argument '__p', but 2 arguments were provided[0m
    explicit pair(_Tuple&& __p)
[0;1;32m             ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/utility:497:5: [0m[0;1;30mnote: [0mcandidate constructor template not viable: requires single argument '__p', but 2 arguments were provided[0m
    pair(_Tuple&& __p)
[0;1;32m    ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/utility:503:5: [0m[0;1;30mnote: [0mcandidate constructor template not viable: requires 3 arguments, but 2 were provided[0m
    pair(piecewise_construct_t __pc,
[0;1;32m    ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/utility:401:5: [0m[0;1;30mnote: [0mcandidate constructor template not viable: requires 0 arguments, but 2 were provided[0m
    pair() _NOEXCEPT_(is_nothrow_default_constructible<first_type>::value &&
[0;1;32m    ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/utility:409:5: [0m[0;1;30mnote: [0mcandidate constructor template not viable: requires 0 arguments, but 2 were provided[0m
    pair() _NOEXCEPT_(is_nothrow_default_constructible<first_type>::value &&
[0;1;32m    ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/utility:562:9: [0m[0;1;30mnote: [0mcandidate constructor template not viable: requires 5 arguments, but 2 were provided[0m
        pair(piecewise_construct_t,
[0;1;32m        ^
[0mIn file included from src/libstore/s3-binary-cache-store.cc:4:
In file included from src/libstore/s3-binary-cache-store.hh:3:
In file included from src/libstore/binary-cache-store.hh:3:
In file included from src/libstore/crypto.hh:3:
In file included from src/libutil/types.hh:8:
[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/map:710:17: [0m[0;1;31merror: [0m[1mno viable overloaded '='[0m
        __ref() = __v.__get_value();
[0;1;32m        ~~~~~~~ ^ ~~~~~~~~~~~~~~~~~
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/__tree:1691:39: [0m[0;1;30mnote: [0min instantiation of member function 'std::__1::__value_type<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, long long>::operator=' requested here[0m
            __cache.__get()->__value_ = *__first;
[0;1;32m                                      ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/__tree:1648:9: [0m[0;1;30mnote: [0min instantiation of function template specialization 'std::__1::__tree<std::__1::__value_type<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, long long>, std::__1::__map_value_compare<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, std::__1::__value_type<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, long long>, std::__1::less<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>>, true>, std::__1::allocator<std::__1::__value_type<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, long long>>>::__assign_multi<std::__1::__tree_const_iterator<std::__1::__value_type<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, long long>, std::__1::__tree_node<std::__1::__value_type<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, long long>, void *> *, long>>' requested here[0m
        __assign_multi(__t.begin(), __t.end());
[0;1;32m        ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/map:1016:21: [0m[0;1;30mnote: [0min instantiation of member function 'std::__1::__tree<std::__1::__value_type<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, long long>, std::__1::__map_value_compare<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, std::__1::__value_type<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, long long>, std::__1::less<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>>, true>, std::__1::allocator<std::__1::__value_type<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, long long>>>::operator=' requested here[0m
            __tree_ = __m.__tree_;
[0;1;32m                    ^
[0m[1m/nix/store/1d5xnwqfkm8jyhsj2fvlsla3ia28hqvs-aws-sdk-cpp-1.9.121-dev/include/aws/core/http/HttpRequest.h:517:131: [0m[0;1;30mnote: [0min instantiation of member function 'std::__1::map<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, long long, std::__1::less<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>>, std::__1::allocator<std::__1::pair<const std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, long long>>>::operator=' requested here[0m
            virtual void SetRequestMetrics(const Aws::Monitoring::HttpClientMetricsCollection& collection) { m_httpRequestMetrics = collection; }
[0;1;32m                                                                                                                                  ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/utility:512:11: [0m[0;1;30mnote: [0mcandidate function not viable: no known conversion from 'const pair<[0;1;36mconst std::__1::__value_type<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, long long>::key_type[0m, [0;1;36mstd::__1::__value_type<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, long long>::mapped_type[0m>' to 'const pair<[0;1;36mstd::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>> &[0m, [0;1;36mlong long &[0m>' for 1st argument[0m
    pair& operator=(typename conditional<
[0;1;32m          ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/utility:525:11: [0m[0;1;30mnote: [0mcandidate function not viable: no known conversion from '[0;1;36mconst [0mpair<[0;1;36mconst std::__1::__value_type<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, long long>::key_type[0m, [0;1;36mstd::__1::__value_type<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, long long>::mapped_type[0m>' to 'pair<[0;1;36mstd::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>> &[0m, [0;1;36mlong long &[0m>' for 1st argument[0m
    pair& operator=(typename conditional<
[0;1;32m          ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/utility:334:62: [0m[0;1;30mnote: [0mcandidate template ignored: disabled by 'enable_if' [with _Tuple = const std::__1::pair<const std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, long long> &][0m
    using _EnableB _LIBCPP_NODEBUG_TYPE = typename enable_if<_Val, bool>::type;
[0;1;32m                                                             ^
[0mIn file included from src/libstore/s3-binary-cache-store.cc:4:
In file included from src/libstore/s3-binary-cache-store.hh:3:
In file included from src/libstore/binary-cache-store.hh:3:
In file included from src/libstore/crypto.hh:3:
In file included from src/libutil/types.hh:8:
[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/map:710:17: [0m[0;1;31merror: [0m[1mno viable overloaded '='[0m
        __ref() = __v.__get_value();
[0;1;32m        ~~~~~~~ ^ ~~~~~~~~~~~~~~~~~
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/__tree:1691:39: [0m[0;1;30mnote: [0min instantiation of member function 'std::__1::__value_type<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>>::operator=' requested here[0m
            __cache.__get()->__value_ = *__first;
[0;1;32m                                      ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/__tree:1648:9: [0m[0;1;30mnote: [0min instantiation of function template specialization 'std::__1::__tree<std::__1::__value_type<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>>, std::__1::__map_value_compare<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, std::__1::__value_type<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>>, std::__1::less<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>>, true>, std::__1::allocator<std::__1::__value_type<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>>>>::__assign_multi<std::__1::__tree_const_iterator<std::__1::__value_type<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>>, std::__1::__tree_node<std::__1::__value_type<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>>, void *> *, long>>' requested here[0m
        __assign_multi(__t.begin(), __t.end());
[0;1;32m        ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/map:1016:21: [0m[0;1;30mnote: [0min instantiation of member function 'std::__1::__tree<std::__1::__value_type<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>>, std::__1::__map_value_compare<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, std::__1::__value_type<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>>, std::__1::less<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>>, true>, std::__1::allocator<std::__1::__value_type<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>>>>::operator=' requested here[0m
            __tree_ = __m.__tree_;
[0;1;32m                    ^
[0m[1m/nix/store/1d5xnwqfkm8jyhsj2fvlsla3ia28hqvs-aws-sdk-cpp-1.9.121-dev/include/aws/core/config/AWSProfileConfigLoader.h:51:109: [0m[0;1;30mnote: [0min instantiation of member function 'std::__1::map<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, std::__1::less<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>>, std::__1::allocator<std::__1::pair<const std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>>>>::operator=' requested here[0m
            inline void SetAllKeyValPairs(const Aws::Map<Aws::String, Aws::String>& map) { m_allKeyValPairs = map; }
[0;1;32m                                                                                                            ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/utility:512:11: [0m[0;1;30mnote: [0mcandidate function not viable: no known conversion from 'const pair<[0;1;36mconst std::__1::__value_type<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>>::key_type[0m, [0;1;36mstd::__1::__value_type<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>>::mapped_type[0m>' to 'const pair<[0;1;36mstd::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>> &[0m, [0;1;36mstd::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>> &[0m>' for 1st argument[0m
    pair& operator=(typename conditional<
[0;1;32m          ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/utility:525:11: [0m[0;1;30mnote: [0mcandidate function not viable: no known conversion from '[0;1;36mconst [0mpair<[0;1;36mconst std::__1::__value_type<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>>::key_type[0m, [0;1;36mstd::__1::__value_type<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>>::mapped_type[0m>' to 'pair<[0;1;36mstd::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>> &[0m, [0;1;36mstd::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>> &[0m>' for 1st argument[0m
    pair& operator=(typename conditional<
[0;1;32m          ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/utility:334:62: [0m[0;1;30mnote: [0mcandidate template ignored: disabled by 'enable_if' [with _Tuple = const std::__1::pair<const std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>> &][0m
    using _EnableB _LIBCPP_NODEBUG_TYPE = typename enable_if<_Val, bool>::type;
[0;1;32m                                                             ^
[0mIn file included from src/libstore/s3-binary-cache-store.cc:3:
In file included from src/libstore/s3.hh:5:
In file included from src/libutil/ref.hh:3:
[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/memory:1634:13: [0m[0;1;31merror: [0m[1mstatic_assert failed due to requirement '__is_cpp17_move_insertable<std::__1::allocator<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>>, false>::value' "The specified type does not meet the requirements of Cpp17MoveInsertable"[0m
            static_assert(__is_cpp17_move_insertable<allocator_type>::value,
[0;1;32m            ^             ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/vector:954:21: [0m[0;1;30mnote: [0min instantiation of function template specialization 'std::__1::allocator_traits<std::__1::allocator<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>>>::__construct_backward_with_exception_guarantees<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>> *>' requested here[0m
    __alloc_traits::__construct_backward_with_exception_guarantees(
[0;1;32m                    ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/vector:1631:5: [0m[0;1;30mnote: [0min instantiation of member function 'std::__1::vector<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, std::__1::allocator<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>>>::__swap_out_circular_buffer' requested here[0m
    __swap_out_circular_buffer(__v);
[0;1;32m    ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/vector:1644:9: [0m[0;1;30mnote: [0min instantiation of function template specialization 'std::__1::vector<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, std::__1::allocator<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>>>::__push_back_slow_path<const std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>> &>' requested here[0m
        __push_back_slow_path(__x);
[0;1;32m        ^
[0m[1m/nix/store/1d5xnwqfkm8jyhsj2fvlsla3ia28hqvs-aws-sdk-cpp-1.9.121-dev/include/aws/s3/model/CORSRule.h:145:120: [0m[0;1;30mnote: [0min instantiation of member function 'std::__1::vector<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, std::__1::allocator<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>>>::push_back' requested here[0m
    inline CORSRule& AddAllowedHeaders(const Aws::String& value) { m_allowedHeadersHasBeenSet = true; m_allowedHeaders.push_back(value); return *this; }
[0;1;32m                                                                                                                       ^
[0mIn file included from src/libstore/s3-binary-cache-store.cc:3:
In file included from src/libstore/s3.hh:5:
In file included from src/libutil/ref.hh:3:
[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/memory:1809:31: [0m[0;1;31merror: [0m[1mno matching constructor for initialization of 'std::__1::pair<const std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>>'[0m
            ::new((void*)__p) _Up(_VSTD::forward<_Args>(__args)...);
[0;1;32m                              ^   ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/memory:1687:21: [0m[0;1;30mnote: [0min instantiation of function template specialization 'std::__1::allocator<std::__1::__tree_node<std::__1::__value_type<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>>, void *>>::construct<std::__1::pair<const std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>>, const std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>> &, const std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>> &>' requested here[0m
                __a.construct(__p, _VSTD::forward<_Args>(__args)...);
[0;1;32m                    ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/memory:1538:14: [0m[0;1;30mnote: [0min instantiation of function template specialization 'std::__1::allocator_traits<std::__1::allocator<std::__1::__tree_node<std::__1::__value_type<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>>, void *>>>::__construct<std::__1::pair<const std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>>, const std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>> &, const std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>> &>' requested here[0m
            {__construct(__has_construct<allocator_type, _Tp*, _Args...>(),
[0;1;32m             ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/__tree:2194:20: [0m[0;1;30mnote: [0min instantiation of function template specialization 'std::__1::allocator_traits<std::__1::allocator<std::__1::__tree_node<std::__1::__value_type<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>>, void *>>>::construct<std::__1::pair<const std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>>, const std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>> &, const std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>> &>' requested here[0m
    __node_traits::construct(__na, _NodeTypes::__get_ptr(__h->__value_), _VSTD::forward<_Args>(__args)...);
[0;1;32m                   ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/__tree:2139:29: [0m[0;1;30mnote: [0min instantiation of function template specialization 'std::__1::__tree<std::__1::__value_type<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>>, std::__1::__map_value_compare<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, std::__1::__value_type<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>>, std::__1::less<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>>, true>, std::__1::allocator<std::__1::__value_type<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>>>>::__construct_node<const std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>> &, const std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>> &>' requested here[0m
        __node_holder __h = __construct_node(_VSTD::forward<_Args>(__args)...);
[0;1;32m                            ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/__tree:1182:16: [0m[0;1;30mnote: [0min instantiation of function template specialization 'std::__1::__tree<std::__1::__value_type<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>>, std::__1::__map_value_compare<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, std::__1::__value_type<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>>, std::__1::less<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>>, true>, std::__1::allocator<std::__1::__value_type<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>>>>::__emplace_unique_key_args<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, const std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>> &, const std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>> &>' requested here[0m
        return __emplace_unique_key_args(__f, _VSTD::forward<_First>(__f),
[0;1;32m               ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/map:1150:24: [0m[0;1;30mnote: [0min instantiation of function template specialization 'std::__1::__tree<std::__1::__value_type<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>>, std::__1::__map_value_compare<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, std::__1::__value_type<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>>, std::__1::less<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>>, true>, std::__1::allocator<std::__1::__value_type<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>>>>::__emplace_unique<const std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>> &, const std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>> &>' requested here[0m
        return __tree_.__emplace_unique(_VSTD::forward<_Args>(__args)...);
[0;1;32m                       ^
[0m[1m/nix/store/1d5xnwqfkm8jyhsj2fvlsla3ia28hqvs-aws-sdk-cpp-1.9.121-dev/include/aws/s3/model/GetObjectResult.h:728:104: [0m[0;1;30mnote: [0min instantiation of function template specialization 'std::__1::map<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, std::__1::less<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>>, std::__1::allocator<std::__1::pair<const std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>>>>::emplace<const std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>> &, const std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>> &>' requested here[0m
    inline GetObjectResult& AddMetadata(const Aws::String& key, const Aws::String& value) { m_metadata.emplace(key, value); return *this; }
[0;1;32m                                                                                                       ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/utility:334:62: [0m[0;1;30mnote: [0mcandidate template ignored: disabled by 'enable_if' [with _Dummy = true][0m
    using _EnableB _LIBCPP_NODEBUG_TYPE = typename enable_if<_Val, bool>::type;
[0;1;32m                                                             ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/utility:334:62: [0m[0;1;30mnote: [0mcandidate template ignored: disabled by 'enable_if' [with _Dummy = true][0m
[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/utility:334:62: [0m[0;1;30mnote: [0mcandidate template ignored: disabled by 'enable_if' [with _U1 = const std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>> &, _U2 = const std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>> &][0m
[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/utility:334:62: [0m[0;1;30mnote: [0mcandidate template ignored: disabled by 'enable_if' [with _U1 = const std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>> &, _U2 = const std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>> &][0m
[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/utility:309:5: [0m[0;1;30mnote: [0mcandidate constructor not viable: requires 1 argument, but 2 were provided[0m
    pair(pair const&) = default;
[0;1;32m    ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/utility:310:5: [0m[0;1;30mnote: [0mcandidate constructor not viable: requires 1 argument, but 2 were provided[0m
    pair(pair&&) = default;
[0;1;32m    ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/utility:453:14: [0m[0;1;30mnote: [0mcandidate constructor template not viable: requires single argument '__p', but 2 arguments were provided[0m
    explicit pair(pair<_U1, _U2> const& __p)
[0;1;32m             ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/utility:462:5: [0m[0;1;30mnote: [0mcandidate constructor template not viable: requires single argument '__p', but 2 arguments were provided[0m
    pair(pair<_U1, _U2> const& __p)
[0;1;32m    ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/utility:471:14: [0m[0;1;30mnote: [0mcandidate constructor template not viable: requires single argument '__p', but 2 arguments were provided[0m
    explicit pair(pair<_U1, _U2>&&__p)
[0;1;32m             ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/utility:480:5: [0m[0;1;30mnote: [0mcandidate constructor template not viable: requires single argument '__p', but 2 arguments were provided[0m
    pair(pair<_U1, _U2>&& __p)
[0;1;32m    ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/utility:489:14: [0m[0;1;30mnote: [0mcandidate constructor template not viable: requires single argument '__p', but 2 arguments were provided[0m
    explicit pair(_Tuple&& __p)
[0;1;32m             ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/utility:497:5: [0m[0;1;30mnote: [0mcandidate constructor template not viable: requires single argument '__p', but 2 arguments were provided[0m
    pair(_Tuple&& __p)
[0;1;32m    ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/utility:503:5: [0m[0;1;30mnote: [0mcandidate constructor template not viable: requires 3 arguments, but 2 were provided[0m
    pair(piecewise_construct_t __pc,
[0;1;32m    ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/utility:401:5: [0m[0;1;30mnote: [0mcandidate constructor template not viable: requires 0 arguments, but 2 were provided[0m
    pair() _NOEXCEPT_(is_nothrow_default_constructible<first_type>::value &&
[0;1;32m    ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/utility:409:5: [0m[0;1;30mnote: [0mcandidate constructor template not viable: requires 0 arguments, but 2 were provided[0m
    pair() _NOEXCEPT_(is_nothrow_default_constructible<first_type>::value &&
[0;1;32m    ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/utility:562:9: [0m[0;1;30mnote: [0mcandidate constructor template not viable: requires 5 arguments, but 2 were provided[0m
        pair(piecewise_construct_t,
[0;1;32m        ^
[0mIn file included from src/libstore/s3-binary-cache-store.cc:3:
In file included from src/libstore/s3.hh:5:
In file included from src/libutil/ref.hh:3:
[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/memory:1809:31: [0m[0;1;31merror: [0m[1mno matching constructor for initialization of 'std::__1::pair<const std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>>'[0m
            ::new((void*)__p) _Up(_VSTD::forward<_Args>(__args)...);
[0;1;32m                              ^   ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/memory:1687:21: [0m[0;1;30mnote: [0min instantiation of function template specialization 'std::__1::allocator<std::__1::__tree_node<std::__1::__value_type<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>>, void *>>::construct<std::__1::pair<const std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>>, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, const std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>> &>' requested here[0m
                __a.construct(__p, _VSTD::forward<_Args>(__args)...);
[0;1;32m                    ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/memory:1538:14: [0m[0;1;30mnote: [0min instantiation of function template specialization 'std::__1::allocator_traits<std::__1::allocator<std::__1::__tree_node<std::__1::__value_type<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>>, void *>>>::__construct<std::__1::pair<const std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>>, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, const std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>> &>' requested here[0m
            {__construct(__has_construct<allocator_type, _Tp*, _Args...>(),
[0;1;32m             ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/__tree:2194:20: [0m[0;1;30mnote: [0min instantiation of function template specialization 'std::__1::allocator_traits<std::__1::allocator<std::__1::__tree_node<std::__1::__value_type<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>>, void *>>>::construct<std::__1::pair<const std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>>, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, const std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>> &>' requested here[0m
    __node_traits::construct(__na, _NodeTypes::__get_ptr(__h->__value_), _VSTD::forward<_Args>(__args)...);
[0;1;32m                   ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/__tree:2139:29: [0m[0;1;30mnote: [0min instantiation of function template specialization 'std::__1::__tree<std::__1::__value_type<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>>, std::__1::__map_value_compare<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, std::__1::__value_type<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>>, std::__1::less<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>>, true>, std::__1::allocator<std::__1::__value_type<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>>>>::__construct_node<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, const std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>> &>' requested here[0m
        __node_holder __h = __construct_node(_VSTD::forward<_Args>(__args)...);
[0;1;32m                            ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/__tree:1182:16: [0m[0;1;30mnote: [0min instantiation of function template specialization 'std::__1::__tree<std::__1::__value_type<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>>, std::__1::__map_value_compare<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, std::__1::__value_type<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>>, std::__1::less<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>>, true>, std::__1::allocator<std::__1::__value_type<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>>>>::__emplace_unique_key_args<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, const std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>> &>' requested here[0m
        return __emplace_unique_key_args(__f, _VSTD::forward<_First>(__f),
[0;1;32m               ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/map:1150:24: [0m[0;1;30mnote: [0min instantiation of function template specialization 'std::__1::__tree<std::__1::__value_type<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>>, std::__1::__map_value_compare<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, std::__1::__value_type<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>>, std::__1::less<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>>, true>, std::__1::allocator<std::__1::__value_type<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>>>>::__emplace_unique<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, const std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>> &>' requested here[0m
        return __tree_.__emplace_unique(_VSTD::forward<_Args>(__args)...);
[0;1;32m                       ^
[0m[1m/nix/store/1d5xnwqfkm8jyhsj2fvlsla3ia28hqvs-aws-sdk-cpp-1.9.121-dev/include/aws/s3/model/GetObjectResult.h:733:99: [0m[0;1;30mnote: [0min instantiation of function template specialization 'std::__1::map<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, std::__1::less<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>>, std::__1::allocator<std::__1::pair<const std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>>>>::emplace<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, const std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>> &>' requested here[0m
    inline GetObjectResult& AddMetadata(Aws::String&& key, const Aws::String& value) { m_metadata.emplace(std::move(key), value); return *this; }
[0;1;32m                                                                                                  ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/utility:334:62: [0m[0;1;30mnote: [0mcandidate template ignored: disabled by 'enable_if' [with _Dummy = true][0m
    using _EnableB _LIBCPP_NODEBUG_TYPE = typename enable_if<_Val, bool>::type;
[0;1;32m                                                             ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/utility:334:62: [0m[0;1;30mnote: [0mcandidate template ignored: disabled by 'enable_if' [with _Dummy = true][0m
[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/utility:334:62: [0m[0;1;30mnote: [0mcandidate template ignored: disabled by 'enable_if' [with _U1 = std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, _U2 = const std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>> &][0m
[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/utility:334:62: [0m[0;1;30mnote: [0mcandidate template ignored: disabled by 'enable_if' [with _U1 = std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>, _U2 = const std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>> &][0m
[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/utility:309:5: [0m[0;1;30mnote: [0mcandidate constructor not viable: requires 1 argument, but 2 were provided[0m
    pair(pair const&) = default;
[0;1;32m    ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/utility:310:5: [0m[0;1;30mnote: [0mcandidate constructor not viable: requires 1 argument, but 2 were provided[0m
    pair(pair&&) = default;
[0;1;32m    ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/utility:453:14: [0m[0;1;30mnote: [0mcandidate constructor template not viable: requires single argument '__p', but 2 arguments were provided[0m
    explicit pair(pair<_U1, _U2> const& __p)
[0;1;32m             ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/utility:462:5: [0m[0;1;30mnote: [0mcandidate constructor template not viable: requires single argument '__p', but 2 arguments were provided[0m
    pair(pair<_U1, _U2> const& __p)
[0;1;32m    ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/utility:471:14: [0m[0;1;30mnote: [0mcandidate constructor template not viable: requires single argument '__p', but 2 arguments were provided[0m
    explicit pair(pair<_U1, _U2>&&__p)
[0;1;32m             ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/utility:480:5: [0m[0;1;30mnote: [0mcandidate constructor template not viable: requires single argument '__p', but 2 arguments were provided[0m
    pair(pair<_U1, _U2>&& __p)
[0;1;32m    ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/utility:489:14: [0m[0;1;30mnote: [0mcandidate constructor template not viable: requires single argument '__p', but 2 arguments were provided[0m
    explicit pair(_Tuple&& __p)
[0;1;32m             ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/utility:497:5: [0m[0;1;30mnote: [0mcandidate constructor template not viable: requires single argument '__p', but 2 arguments were provided[0m
    pair(_Tuple&& __p)
[0;1;32m    ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/utility:503:5: [0m[0;1;30mnote: [0mcandidate constructor template not viable: requires 3 arguments, but 2 were provided[0m
    pair(piecewise_construct_t __pc,
[0;1;32m    ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/utility:401:5: [0m[0;1;30mnote: [0mcandidate constructor template not viable: requires 0 arguments, but 2 were provided[0m
    pair() _NOEXCEPT_(is_nothrow_default_constructible<first_type>::value &&
[0;1;32m    ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/utility:409:5: [0m[0;1;30mnote: [0mcandidate constructor template not viable: requires 0 arguments, but 2 were provided[0m
    pair() _NOEXCEPT_(is_nothrow_default_constructible<first_type>::value &&
[0;1;32m    ^
[0m[1m/nix/store/aax3ffv5dryzkp7phgfy2mdjj3h7qis3-libcxx-11.1.0-dev/include/c++/v1/utility:562:9: [0m[0;1;30mnote: [0mcandidate constructor template not viable: requires 5 arguments, but 2 were provided[0m
        pair(piecewise_construct_t,
[0;1;32m        ^
[0m  CXX    src/libstore/store-api.o
  CXX    src/libstore/local-binary-cache-store.o
  CXX    src/libstore/legacy-ssh-store.o
  CXX    src/libstore/uds-remote-store.o
[0;1;31mfatal error: [0mtoo many errors emitted, stopping now [-ferror-limit=][0m
20 errors generated.
make: *** [mk/patterns.mk:3: src/libstore/s3-binary-cache-store.o] Error 1
make: *** Waiting for unfinished jobs....

```
