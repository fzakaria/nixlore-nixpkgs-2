From: "dsanson" <dsanson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixpkgs.haskellPackages.glib fails to build on Mac 10.15.5
Date: Sat, 18 Jul 2020 22:37:30 +0000
Message-ID: <93444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93444
X-GitHub-Login: dsanson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
nixpkgs.haskellPackages.glib fails to build on Mac 10.15.5. I suspect this is Mac specific both because of the error message, and because the error arose when trying to build a project that others have successfully built on Linux.

**To Reproduce**
Steps to reproduce the behavior:

`nix-build -A nixpkgs.haskellPackages.glib`

**Expected behavior**
    a successful build

**Screenshots**
```
these derivations will be built:
  /nix/store/ma52wcqqwdkl0hwswzf5prry45wdrbyh-glib-0.13.8.0.drv
building '/nix/store/ma52wcqqwdkl0hwswzf5prry45wdrbyh-glib-0.13.8.0.drv'...
setupCompilerEnvironmentPhase
Build with /nix/store/l5vbpnpai3lf1n235z6z4n3bd5pqg458-ghc-8.6.5.
unpacking sources
unpacking source archive /nix/store/fyszfkh7wl77zkricvqk0rw5c1a61z8s-glib-0.13.8.0.tar.gz
source root is glib-0.13.8.0
setting SOURCE_DATE_EPOCH to timestamp 1000000000 of file glib-0.13.8.0/glib.cabal
patching sources
compileBuildDriverPhase
setupCompileFlags: -package-db=/private/var/folders/gr/_gkpfrtn4dn83bkb2v9d8ncc0000gq/T/nix-build-glib-0.13.8.0.drv-0/setup-package.conf.d -j4 -threaded
[1 of 1] Compiling Main             ( Setup.hs, /private/var/folders/gr/_gkpfrtn4dn83bkb2v9d8ncc0000gq/T/nix-build-glib-0.13.8.0.drv-0/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/h9ywyr6jzc2xffsy7mpsnpginkfvaq1q-glib-0.13.8.0 --libdir=$prefix/lib/$compiler --libsubdir=$abi/$libname --docdir=/nix/store/6v1cd3ildrx1fl3gpzwg384447izjcns-glib-0.13.8.0-doc/share/doc/glib-0.13.8.0 --with-gcc=clang --package-db=/private/var/folders/gr/_gkpfrtn4dn83bkb2v9d8ncc0000gq/T/nix-build-glib-0.13.8.0.drv-0/package.conf.d --ghc-option=-j4 --disable-split-objs --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --extra-include-dirs=/nix/store/4lyf6mm1sn39mcpmfnvpbzd9csz8v0lx-libc++-7.1.0/include --extra-lib-dirs=/nix/store/4lyf6mm1sn39mcpmfnvpbzd9csz8v0lx-libc++-7.1.0/lib --extra-include-dirs=/nix/store/ngcjs140k6axgmn6h4kixkmpp94h3li4-libc++abi-7.1.0/include --extra-lib-dirs=/nix/store/ngcjs140k6axgmn6h4kixkmpp94h3li4-libc++abi-7.1.0/lib --extra-include-dirs=/nix/store/kasywv6z96sd5p0k9g77q3fm3s2ppx1f-compiler-rt-7.1.0-dev/include --extra-lib-dirs=/nix/store/m5wjpn9a3gvrm3085g6dij6i8kprl8sn-compiler-rt-7.1.0/lib --extra-lib-dirs=/nix/store/8skpa17x02qycl8y5ddpb733mk8cqsk2-ncurses-6.1-20190112/lib --extra-lib-dirs=/nix/store/b8mjzv7f1l10kvabrmbrk6py7sih93dn-libffi-3.3/lib --extra-lib-dirs=/nix/store/ssc953g8jqp6r94gyazkzbxi49cfk86z-gmp-6.2.0/lib --extra-include-dirs=/nix/store/vxsc472hjsyj813yhjmljf5ql3xr0ggd-libiconv-osx-10.12.6/include --extra-lib-dirs=/nix/store/vxsc472hjsyj813yhjmljf5ql3xr0ggd-libiconv-osx-10.12.6/lib --extra-include-dirs=/nix/store/nbhknhcbdvp6vay9bpda4v12im8799wk-glib-2.62.4-dev/include --extra-lib-dirs=/nix/store/nbhknhcbdvp6vay9bpda4v12im8799wk-glib-2.62.4-dev/lib --extra-include-dirs=/nix/store/k15nfhym3sx5wxyr1hi6a6v0mpxb1lxj-zlib-1.2.11-dev/include --extra-lib-dirs=/nix/store/k15nfhym3sx5wxyr1hi6a6v0mpxb1lxj-zlib-1.2.11-dev/lib --extra-lib-dirs=/nix/store/z3c65g01c3wswr76d1ilryvgpdx1ah2b-zlib-1.2.11/lib --extra-include-dirs=/nix/store/bpzps2zfars2ircr34zn1168gmsim6p5-libffi-3.3-dev/include --extra-lib-dirs=/nix/store/bpzps2zfars2ircr34zn1168gmsim6p5-libffi-3.3-dev/lib --extra-lib-dirs=/nix/store/b8mjzv7f1l10kvabrmbrk6py7sih93dn-libffi-3.3/lib --extra-include-dirs=/nix/store/f4cw1vb86cdajhyra47vbl6sqjbczwyc-gettext-0.20.1/include --extra-lib-dirs=/nix/store/f4cw1vb86cdajhyra47vbl6sqjbczwyc-gettext-0.20.1/lib --extra-include-dirs=/nix/store/vxsc472hjsyj813yhjmljf5ql3xr0ggd-libiconv-osx-10.12.6/include --extra-lib-dirs=/nix/store/vxsc472hjsyj813yhjmljf5ql3xr0ggd-libiconv-osx-10.12.6/lib --extra-lib-dirs=/nix/store/iqlb1i8b29i8ib11qsnni9yfamq8n2k1-glib-2.62.4/lib --extra-include-dirs=/nix/store/nbhknhcbdvp6vay9bpda4v12im8799wk-glib-2.62.4-dev/include --extra-lib-dirs=/nix/store/nbhknhcbdvp6vay9bpda4v12im8799wk-glib-2.62.4-dev/lib --extra-framework-dirs=/nix/store/abg8pfpqflpq9842cvkm383mhggydfmc-swift-corefoundation/Library/Frameworks
Using Parsec parser
Configuring glib-0.13.8.0...
Flags chosen: closure_signals=True
Dependency base ==4.*: using base-4.12.0.0
Dependency bytestring >=0.9.1.10 && <0.11: using bytestring-0.10.8.2
Dependency containers -any: using containers-0.6.0.1
Dependency text >=1.0.0.0 && <1.3: using text-1.2.3.1
Dependency utf8-string >=0.2 && <1.1: using utf8-string-1.0.1.1
Dependency glib-2.0 -any: using version 2.62.4
Dependency gobject-2.0 -any: using version 2.62.4
Source component graph: component lib
Configured component graph:
    component glib-0.13.8.0-3ErCUe0NjktHsDqJUdDF32
        include base-4.12.0.0
        include bytestring-0.10.8.2
        include containers-0.6.0.1
        include text-1.2.3.1
        include utf8-string-1.0.1.1-Geq8jdOv4Q3LkcQoEOWDVv
Linked component graph:
    unit glib-0.13.8.0-3ErCUe0NjktHsDqJUdDF32
        include base-4.12.0.0
        include bytestring-0.10.8.2
        include containers-0.6.0.1
        include text-1.2.3.1
        include utf8-string-1.0.1.1-Geq8jdOv4Q3LkcQoEOWDVv
        System.Glib=glib-0.13.8.0-3ErCUe0NjktHsDqJUdDF32:System.Glib,System.Glib.Attributes=glib-0.13.8.0-3ErCUe0NjktHsDqJUdDF32:System.Glib.Attributes,System.Glib.FFI=glib-0.13.8.0-3ErCUe0NjktHsDqJUdDF32:System.Glib.FFI,System.Glib.Flags=glib-0.13.8.0-3ErCUe0NjktHsDqJUdDF32:System.Glib.Flags,System.Glib.GDateTime=glib-0.13.8.0-3ErCUe0NjktHsDqJUdDF32:System.Glib.GDateTime,System.Glib.GError=glib-0.13.8.0-3ErCUe0NjktHsDqJUdDF32:System.Glib.GError,System.Glib.GList=glib-0.13.8.0-3ErCUe0NjktHsDqJUdDF32:System.Glib.GList,System.Glib.GObject=glib-0.13.8.0-3ErCUe0NjktHsDqJUdDF32:System.Glib.GObject,System.Glib.GParameter=glib-0.13.8.0-3ErCUe0NjktHsDqJUdDF32:System.Glib.GParameter,System.Glib.GString=glib-0.13.8.0-3ErCUe0NjktHsDqJUdDF32:System.Glib.GString,System.Glib.GType=glib-0.13.8.0-3ErCUe0NjktHsDqJUdDF32:System.Glib.GType,System.Glib.GTypeConstants=glib-0.13.8.0-3ErCUe0NjktHsDqJUdDF32:System.Glib.GTypeConstants,System.Glib.GValue=glib-0.13.8.0-3ErCUe0NjktHsDqJUdDF32:System.Glib.GValue,System.Glib.GValueTypes=glib-0.13.8.0-3ErCUe0NjktHsDqJUdDF32:System.Glib.GValueTypes,System.Glib.MainLoop=glib-0.13.8.0-3ErCUe0NjktHsDqJUdDF32:System.Glib.MainLoop,System.Glib.Properties=glib-0.13.8.0-3ErCUe0NjktHsDqJUdDF32:System.Glib.Properties,System.Glib.Signals=glib-0.13.8.0-3ErCUe0NjktHsDqJUdDF32:System.Glib.Signals,System.Glib.StoreValue=glib-0.13.8.0-3ErCUe0NjktHsDqJUdDF32:System.Glib.StoreValue,System.Glib.Types=glib-0.13.8.0-3ErCUe0NjktHsDqJUdDF32:System.Glib.Types,System.Glib.UTFString=glib-0.13.8.0-3ErCUe0NjktHsDqJUdDF32:System.Glib.UTFString,System.Glib.Utils=glib-0.13.8.0-3ErCUe0NjktHsDqJUdDF32:System.Glib.Utils
Ready component graph:
    definite glib-0.13.8.0-3ErCUe0NjktHsDqJUdDF32
        depends base-4.12.0.0
        depends bytestring-0.10.8.2
        depends containers-0.6.0.1
        depends text-1.2.3.1
        depends utf8-string-1.0.1.1-Geq8jdOv4Q3LkcQoEOWDVv
Using Cabal-2.4.0.1 compiled by ghc-8.6
Using compiler: ghc-8.6.5
Using install prefix:
/nix/store/h9ywyr6jzc2xffsy7mpsnpginkfvaq1q-glib-0.13.8.0
Executables installed in:
/nix/store/h9ywyr6jzc2xffsy7mpsnpginkfvaq1q-glib-0.13.8.0/bin
Libraries installed in:
/nix/store/h9ywyr6jzc2xffsy7mpsnpginkfvaq1q-glib-0.13.8.0/lib/ghc-8.6.5/x86_64-osx-ghc-8.6.5/glib-0.13.8.0-3ErCUe0NjktHsDqJUdDF32
Dynamic Libraries installed in:
/nix/store/h9ywyr6jzc2xffsy7mpsnpginkfvaq1q-glib-0.13.8.0/lib/ghc-8.6.5/x86_64-osx-ghc-8.6.5
Private executables installed in:
/nix/store/h9ywyr6jzc2xffsy7mpsnpginkfvaq1q-glib-0.13.8.0/libexec/x86_64-osx-ghc-8.6.5/glib-0.13.8.0
Data files installed in:
/nix/store/h9ywyr6jzc2xffsy7mpsnpginkfvaq1q-glib-0.13.8.0/share/x86_64-osx-ghc-8.6.5/glib-0.13.8.0
Documentation installed in:
/nix/store/6v1cd3ildrx1fl3gpzwg384447izjcns-glib-0.13.8.0-doc/share/doc/glib-0.13.8.0
Configuration files installed in:
/nix/store/h9ywyr6jzc2xffsy7mpsnpginkfvaq1q-glib-0.13.8.0/etc
No alex found
Using ar found on system at:
/nix/store/cirz7w41556q22z4p2hdvivmhjbyn8m8-cctools-binutils-darwin-927.0.2/bin/ar
No c2hs found
No cpphs found
No doctest found
Using gcc version 4.2.1 given by user at:
/nix/store/l7n8l2lrcmc7560yxi0rzczwfwj84m99-clang-wrapper-7.1.0/bin/clang
Using ghc version 8.6.5 found on system at:
/nix/store/l5vbpnpai3lf1n235z6z4n3bd5pqg458-ghc-8.6.5/bin/ghc
Using ghc-pkg version 8.6.5 found on system at:
/nix/store/l5vbpnpai3lf1n235z6z4n3bd5pqg458-ghc-8.6.5/bin/ghc-pkg
No ghcjs found
No ghcjs-pkg found
No greencard found
Using gtk2hsC2hs version 0.13.13 found on system at:
/nix/store/j6c7hydyl7pafdyqnxky636798pf9cvk-gtk2hs-buildtools-0.13.8.0/bin/gtk2hsC2hs
Using gtk2hsHookGenerator found on system at:
/nix/store/j6c7hydyl7pafdyqnxky636798pf9cvk-gtk2hs-buildtools-0.13.8.0/bin/gtk2hsHookGenerator
Using gtk2hsTypeGen found on system at:
/nix/store/j6c7hydyl7pafdyqnxky636798pf9cvk-gtk2hs-buildtools-0.13.8.0/bin/gtk2hsTypeGen
Using haddock version 2.22.0 found on system at:
/nix/store/l5vbpnpai3lf1n235z6z4n3bd5pqg458-ghc-8.6.5/bin/haddock
No happy found
Using haskell-suite found on system at: haskell-suite-dummy-location
Using haskell-suite-pkg found on system at: haskell-suite-pkg-dummy-location
No hmake found
Using hpc version 0.67 found on system at:
/nix/store/l5vbpnpai3lf1n235z6z4n3bd5pqg458-ghc-8.6.5/bin/hpc
Using hsc2hs version 0.68.5 found on system at:
/nix/store/l5vbpnpai3lf1n235z6z4n3bd5pqg458-ghc-8.6.5/bin/hsc2hs
Using hscolour version 1.24 found on system at:
/nix/store/c8jb8hc7xs1lwi4c4rc1chdf8zg0wc9r-hscolour-1.24.4/bin/HsColour
No jhc found
Using ld found on system at:
/nix/store/0m4qx9cim9hgvw2wk8qs95rib7kq9a1h-cctools-binutils-darwin-wrapper-927.0.2/bin/ld
Using pkg-config version 0.29.2 found on system at:
/nix/store/j8sb2qw620h65f3dl7b25am0icpsvhri-pkg-config-0.29.2/bin/pkg-config
Using runghc version 8.6.5 found on system at:
/nix/store/l5vbpnpai3lf1n235z6z4n3bd5pqg458-ghc-8.6.5/bin/runghc
Using strip found on system at:
/nix/store/cirz7w41556q22z4p2hdvivmhjbyn8m8-cctools-binutils-darwin-927.0.2/bin/strip
Using tar found on system at:
/nix/store/i4613b1iiqq0kaxghbwba01ck9j6lg2z-gnutar-1.32/bin/tar
No uhc found
/nix/store/j8sb2qw620h65f3dl7b25am0icpsvhri-pkg-config-0.29.2/bin/pkg-config --modversion glib-2.0
/nix/store/j8sb2qw620h65f3dl7b25am0icpsvhri-pkg-config-0.29.2/bin/pkg-config --modversion gobject-2.0
building
Preprocessing library for glib-0.13.8.0..
Setup: Error in C header file.

/nix/store/f573hx6rga70hx5xjqrvqa58jkdxdl91-Libsystem-osx-10.12.6/include/time.h:153: (column 17) [FATAL] 
  >>> Syntax error!
  The symbol `__attribute__' does not fit here.

builder for '/nix/store/ma52wcqqwdkl0hwswzf5prry45wdrbyh-glib-0.13.8.0.drv' failed with exit code 1
error: build of '/nix/store/ma52wcqqwdkl0hwswzf5prry45wdrbyh-glib-0.13.8.0.drv' failed
```
**Notify maintainers**
@lovek323 @raskin @worldofpeace

**Metadata**
```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.5.0, macOS 10.15.5`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.7`
 - channels(desanso): `"darwin, nixpkgs-20.09pre235020.24b55081f5f"`
 - channels(root): `"darwin, nixpkgs-20.09pre235020.24b55081f5f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/93444
