From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The NixOS SD image cannot be cross-compiled
Date: Wed, 20 Jan 2021 19:24:09 +0000
Message-ID: <106759.c763876946@nixpkgs.nixlore.dev>
In-Reply-To: <106759@nixpkgs.nixlore.dev>
References: <106759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106759#issuecomment-763876946
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix` is also broken:
```bash
$ nix-build channel:nixos-unstable -A pkgsCross.armv7l-hf-multiplatform.nix
these 2 derivations will be built:
  /nix/store/9a2fjmigyqab2qfzi2m84dixi0inpfbn-aws-sdk-cpp-1.8.113-armv7l-unknown-linux-gnueabihf.drv
  /nix/store/1ssspmj2bvf6l7kavpcihlimd47wyx97-nix-2.3.10-armv7l-unknown-linux-gnueabihf.drv
building '/nix/store/9a2fjmigyqab2qfzi2m84dixi0inpfbn-aws-sdk-cpp-1.8.113-armv7l-unknown-linux-gnueabihf.drv'...
unpacking sources
unpacking source archive /nix/store/pwgmmhrfzq8ymbyck3jbd7jpqkk9j6xp-source
source root is source
patching sources
applying patch /nix/store/frvfi397b88f6c91p371z5r2940x005p-cmake-dirs.patch
patching file cmake/AWSSDKConfig.cmake
Hunk #1 succeeded at 86 (offset -11 lines).
patching file cmake/utilities.cmake
Hunk #1 succeeded at 39 (offset -4 lines).
Hunk #2 succeeded at 54 (offset -4 lines).
patching file toolchains/pkg-config.pc.in
applying patch /nix/store/yf9794whcciambbhx6vms7vhyj4mpsga-aws-sdk-cpp-TransferManager-ContentEncoding.patch
patching file aws-cpp-sdk-transfer/include/aws/transfer/TransferHandle.h
patching file aws-cpp-sdk-transfer/include/aws/transfer/TransferManager.h
patching file aws-cpp-sdk-transfer/source/transfer/TransferManager.cpp
updateAutotoolsGnuConfigScriptsPhase
configuring
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_SKIP_BUILD_RPATH=ON -DBUILD_TESTING=OFF -D
CMAKE_INSTALL_LOCALEDIR=/nix/store/nlgw7vh3nrzcjcswfzkb5lrbpckmddw1-aws-sdk-cpp-1.8.113-armv7l-unknown-linux-gnueabihf/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/nlgw7vh3nrzcjcswfzkb5lrbpckmddw1-aws-sdk-
cpp-1.8.113-armv7l-unknown-linux-gnueabihf/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/nlgw7vh3nrzcjcswfzkb5lrbpckmddw1-aws-sdk-cpp-1.8.113-armv7l-unknown-linux-gnueabihf/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/nlgw
7vh3nrzcjcswfzkb5lrbpckmddw1-aws-sdk-cpp-1.8.113-armv7l-unknown-linux-gnueabihf/share/doc/aws-cpp-sdk-all -DCMAKE_INSTALL_INFODIR=/nix/store/nlgw7vh3nrzcjcswfzkb5lrbpckmddw1-aws-sdk-cpp-1.8.113-armv7l-unknown-li
nux-gnueabihf/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/nlgw7vh3nrzcjcswfzkb5lrbpckmddw1-aws-sdk-cpp-1.8.113-armv7l-unknown-linux-gnueabihf/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/knf9jzldjcly49jck
8y8pic54sygn13n-aws-sdk-cpp-1.8.113-armv7l-unknown-linux-gnueabihf-dev/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/knf9jzldjcly49jck8y8pic54sygn13n-aws-sdk-cpp-1.8.113-armv7l-unknown-linux-gnueabihf-dev/includ
e -DCMAKE_INSTALL_SBINDIR=/nix/store/nlgw7vh3nrzcjcswfzkb5lrbpckmddw1-aws-sdk-cpp-1.8.113-armv7l-unknown-linux-gnueabihf/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/nlgw7vh3nrzcjcswfzkb5lrbpckmddw1-aws-sdk-cpp-1.8.11
3-armv7l-unknown-linux-gnueabihf/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/nlgw7vh3nrzcjcswfzkb5lrbpckmddw1-aws-sdk-cpp-1.8.113-armv7l-unknown-linux-gnueabihf/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYS
ROOT= -DCMAKE_OSX_ARCHITECTURES=x86_64 -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/abj35mb9qx0494jbik029r9h1ck7siqr-armv7l-unknown-linux-gnueabihf-binutils-2.34/bin/armv7l-unknown-linux-gnueabihf-strip
-DCMAKE_RANLIB=/nix/store/abj35mb9qx0494jbik029r9h1ck7siqr-armv7l-unknown-linux-gnueabihf-binutils-2.34/bin/armv7l-unknown-linux-gnueabihf-ranlib -DCMAKE_AR=/nix/store/abj35mb9qx0494jbik029r9h1ck7siqr-armv7l-unk
nown-linux-gnueabihf-binutils-2.34/bin/armv7l-unknown-linux-gnueabihf-ar -DCMAKE_C_COMPILER=armv7l-unknown-linux-gnueabihf-gcc -DCMAKE_CXX_COMPILER=armv7l-unknown-linux-gnueabihf-g++ -DCMAKE_INSTALL_PREFIX=/nix/
store/nlgw7vh3nrzcjcswfzkb5lrbpckmddw1-aws-sdk-cpp-1.8.113-armv7l-unknown-linux-gnueabihf -DBUILD_DEPS=OFF -DCMAKE_SKIP_BUILD_RPATH=OFF -DCUSTOM_MEMORY_MANAGEMENT=0 -DENABLE_TESTING=OFF -DCURL_HAS_H2=0 -DBUILD_O
NLY=s3;transfer -DCMAKE_SYSTEM_NAME=Linux -DCMAKE_SYSTEM_PROCESSOR=armv7l -DCMAKE_HOST_SYSTEM_NAME=Linux -DCMAKE_HOST_SYSTEM_PROCESSOR=x86_64
-- Could NOT find Git (missing: GIT_EXECUTABLE)
-- TARGET_ARCH not specified; inferring host OS to be platform compilation target
-- Building AWS libraries as shared objects
-- Generating linux build config
-- Building project version: 1.8.113
-- The CXX compiler identification is GNU 10.2.0
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/8md3fz3fsa7i4n32v34wiwxpr8nkx3cv-armv7l-unknown-linux-gnueabihf-stage-final-gcc-debug-wrapper-10.2.0/bin/armv7l-unknown-linux-gnueabihf-g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Found ZLIB: /nix/store/j5j26f5vb79f1k1dm2yyf33z0pmfmsm3-zlib-1.2.11-armv7l-unknown-linux-gnueabihf/lib/libz.so (found version "1.2.11")
--   Zlib library: /nix/store/j5j26f5vb79f1k1dm2yyf33z0pmfmsm3-zlib-1.2.11-armv7l-unknown-linux-gnueabihf/lib/libz.so
-- Encryption: Openssl
-- Found OpenSSL: /nix/store/xfhz0rvqfyja4pxnlv29c649cdyx4vdq-openssl-1.1.1i-armv7l-unknown-linux-gnueabihf/lib/libcrypto.so (found version "1.1.1i")
--   Openssl include directory: /nix/store/2k6z1k39pfz6yggcnl0xamxnj96qi3m6-openssl-1.1.1i-armv7l-unknown-linux-gnueabihf-dev/include
--   Openssl library: /nix/store/xfhz0rvqfyja4pxnlv29c649cdyx4vdq-openssl-1.1.1i-armv7l-unknown-linux-gnueabihf/lib/libssl.so;/nix/store/xfhz0rvqfyja4pxnlv29c649cdyx4vdq-openssl-1.1.1i-armv7l-unknown-linux-gnuea
bihf/lib/libcrypto.so
-- Http client: Curl
-- Found CURL: /nix/store/379nw3zfwah0jcmzih1d9z8wyqis7z9f-curl-7.74.0-armv7l-unknown-linux-gnueabihf/lib/libcurl.so (found version "7.74.0")
--   Curl include directory: /nix/store/5498i8ywdkk7phy804lx8q7dxdcp6b6i-curl-7.74.0-armv7l-unknown-linux-gnueabihf-dev/include
--   Curl library: /nix/store/379nw3zfwah0jcmzih1d9z8wyqis7z9f-curl-7.74.0-armv7l-unknown-linux-gnueabihf/lib/libcurl.so
-- Performing Test HAVE_ATOMICS_WITHOUT_LIBATOMIC
-- Performing Test HAVE_ATOMICS_WITHOUT_LIBATOMIC - Success
-- Considering s3
-- Considering transfer
-- Looking for pathconf
-- Looking for pathconf - found
-- Looking for umask
-- Looking for umask - found
-- The C compiler identification is GNU 10.2.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/8md3fz3fsa7i4n32v34wiwxpr8nkx3cv-armv7l-unknown-linux-gnueabihf-stage-final-gcc-debug-wrapper-10.2.0/bin/armv7l-unknown-linux-gnueabihf-gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Updating version info to 1.8.113
-- Custom memory management disabled
-- Performing Test CURL_HAS_TLS_PROXY
CMake Error: TRY_RUN() invoked in cross-compiling mode, please set the following cache variables appropriately:
   CURL_HAS_TLS_PROXY_EXITCODE (advanced)
   CURL_HAS_TLS_PROXY_EXITCODE__TRYRUN_OUTPUT (advanced)
For details see /build/source/build/TryRunResults.cmake
-- Performing Test CURL_HAS_TLS_PROXY - Failed
-- Looking for pthread.h
-- Looking for pthread.h - found
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Failed
-- Check if compiler accepts -pthread
-- Check if compiler accepts -pthread - yes
-- Found Threads: TRUE
-- Found LibCrypto: /nix/store/xfhz0rvqfyja4pxnlv29c649cdyx4vdq-openssl-1.1.1i-armv7l-unknown-linux-gnueabihf/lib/libcrypto.so
-- LibCrypto Include Dir: /nix/store/2k6z1k39pfz6yggcnl0xamxnj96qi3m6-openssl-1.1.1i-armv7l-unknown-linux-gnueabihf-dev/include
-- LibCrypto Shared Lib:  /nix/store/xfhz0rvqfyja4pxnlv29c649cdyx4vdq-openssl-1.1.1i-armv7l-unknown-linux-gnueabihf/lib/libcrypto.so
-- LibCrypto Static Lib:  LibCrypto_STATIC_LIBRARY-NOTFOUND
-- LibCrypto Include Dir: /nix/store/2k6z1k39pfz6yggcnl0xamxnj96qi3m6-openssl-1.1.1i-armv7l-unknown-linux-gnueabihf-dev/include
-- LibCrypto Shared Lib:  /nix/store/xfhz0rvqfyja4pxnlv29c649cdyx4vdq-openssl-1.1.1i-armv7l-unknown-linux-gnueabihf/lib/libcrypto.so
-- LibCrypto Static Lib:  LibCrypto_STATIC_LIBRARY-NOTFOUND
-- Configuring incomplete, errors occurred!
See also "/build/source/build/CMakeFiles/CMakeOutput.log".
See also "/build/source/build/CMakeFiles/CMakeError.log".
error: --- Error --- nix-daemon
builder for '/nix/store/9a2fjmigyqab2qfzi2m84dixi0inpfbn-aws-sdk-cpp-1.8.113-armv7l-unknown-linux-gnueabihf.drv' failed with exit code 1; last 10 log lines:
  -- Found LibCrypto: /nix/store/xfhz0rvqfyja4pxnlv29c649cdyx4vdq-openssl-1.1.1i-armv7l-unknown-linux-gnueabihf/lib/libcrypto.so
  -- LibCrypto Include Dir: /nix/store/2k6z1k39pfz6yggcnl0xamxnj96qi3m6-openssl-1.1.1i-armv7l-unknown-linux-gnueabihf-dev/include
  -- LibCrypto Shared Lib:  /nix/store/xfhz0rvqfyja4pxnlv29c649cdyx4vdq-openssl-1.1.1i-armv7l-unknown-linux-gnueabihf/lib/libcrypto.so
  -- LibCrypto Static Lib:  LibCrypto_STATIC_LIBRARY-NOTFOUND
  -- LibCrypto Include Dir: /nix/store/2k6z1k39pfz6yggcnl0xamxnj96qi3m6-openssl-1.1.1i-armv7l-unknown-linux-gnueabihf-dev/include
  -- LibCrypto Shared Lib:  /nix/store/xfhz0rvqfyja4pxnlv29c649cdyx4vdq-openssl-1.1.1i-armv7l-unknown-linux-gnueabihf/lib/libcrypto.so
  -- LibCrypto Static Lib:  LibCrypto_STATIC_LIBRARY-NOTFOUND
  -- Configuring incomplete, errors occurred!
  See also "/build/source/build/CMakeFiles/CMakeOutput.log".
  See also "/build/source/build/CMakeFiles/CMakeError.log".
error: --- Error --- nix-build
1 dependencies of derivation '/nix/store/1ssspmj2bvf6l7kavpcihlimd47wyx97-nix-2.3.10-armv7l-unknown-linux-gnueabihf.drv' failed to build
```
