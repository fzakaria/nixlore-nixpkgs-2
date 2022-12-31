From: "Juanjo Presa" <juanjop@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] urbit: 0.7.3 -> 1.15
Date: Sat, 31 Dec 2022 11:16:46 +0000
Message-ID: <208483.patch.223e0c4dbe99@nixpkgs.nixlore.dev>
In-Reply-To: <208483@nixpkgs.nixlore.dev>
References: <208483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208483/commits/223e0c4dbe9947243b2773e1772f15b41c27beda
X-GitHub-Login: oneingan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/urbit/ca-bundle.nix                 |  29 +++
 pkgs/misc/urbit/default.nix                   | 103 ++++++++---
 pkgs/misc/urbit/ent.nix                       |  14 ++
 pkgs/misc/urbit/fetch-github-lfs.nix          | 107 +++++++++++
 .../urbit/libaes_siv/cmakefiles_static.patch  |  34 ++++
 pkgs/misc/urbit/libaes_siv/default.nix        |  17 ++
 .../disable-stackvma_fault-linux-arm.patch    |  11 ++
 .../disable-stackvma_fault-linux-i386.patch   |  11 ++
 pkgs/misc/urbit/lmdb/darwin-fsync.patch       |  13 ++
 pkgs/misc/urbit/murmur3.nix                   |  17 ++
 pkgs/misc/urbit/pill/ivory.nix                |  42 +++++
 pkgs/misc/urbit/pill/ivory.sh                 |  40 ++++
 pkgs/misc/urbit/softfloat3.nix                |  28 +++
 pkgs/misc/urbit/sources.json                  | 123 +++++++++++++
 pkgs/misc/urbit/sources.nix                   | 174 ++++++++++++++++++
 pkgs/misc/urbit/urbit.nix                     |  87 +++++++++
 pkgs/misc/urbit/urcrypt.nix                   |  21 +++
 17 files changed, 842 insertions(+), 29 deletions(-)
 create mode 100644 pkgs/misc/urbit/ca-bundle.nix
 create mode 100644 pkgs/misc/urbit/ent.nix
 create mode 100644 pkgs/misc/urbit/fetch-github-lfs.nix
 create mode 100644 pkgs/misc/urbit/libaes_siv/cmakefiles_static.patch
 create mode 100644 pkgs/misc/urbit/libaes_siv/default.nix
 create mode 100644 pkgs/misc/urbit/libsigsegv/disable-stackvma_fault-linux-arm.patch
 create mode 100644 pkgs/misc/urbit/libsigsegv/disable-stackvma_fault-linux-i386.patch
 create mode 100644 pkgs/misc/urbit/lmdb/darwin-fsync.patch
 create mode 100644 pkgs/misc/urbit/murmur3.nix
 create mode 100644 pkgs/misc/urbit/pill/ivory.nix
 create mode 100644 pkgs/misc/urbit/pill/ivory.sh
 create mode 100644 pkgs/misc/urbit/softfloat3.nix
 create mode 100644 pkgs/misc/urbit/sources.json
 create mode 100644 pkgs/misc/urbit/sources.nix
 create mode 100644 pkgs/misc/urbit/urbit.nix
 create mode 100644 pkgs/misc/urbit/urcrypt.nix

diff --git a/pkgs/misc/urbit/ca-bundle.nix b/pkgs/misc/urbit/ca-bundle.nix
new file mode 100644
index 000000000000..ddef1fb3e5cb
--- /dev/null
+++ b/pkgs/misc/urbit/ca-bundle.nix
@@ -0,0 +1,29 @@
+{ stdenvNoCC, xxd, cacert }:
+
+stdenvNoCC.mkDerivation {
+  name = "ca-bundle";
+
+  nativeBuildInputs = [ cacert xxd ];
+
+  phases = [ "installPhase" ];
+
+  installPhase = ''
+    set -euo pipefail
+
+    if ! [ -f "$SSL_CERT_FILE" ]; then
+      header "$SSL_CERT_FILE doesn't exist"
+      exit 1
+    fi
+
+    mkdir include
+
+    cat $SSL_CERT_FILE > include/ca-bundle.crt
+    xxd -i include/ca-bundle.crt > ca-bundle.h
+
+    mkdir -p $out/include
+
+    mv ca-bundle.h $out/include
+  '';
+
+  preferLocalBuild = true;
+}
diff --git a/pkgs/misc/urbit/default.nix b/pkgs/misc/urbit/default.nix
index 9ea1fc64c3f3..3e893f9bf839 100644
--- a/pkgs/misc/urbit/default.nix
+++ b/pkgs/misc/urbit/default.nix
@@ -1,31 +1,76 @@
-{ lib, stdenv, fetchFromGitHub, curl, git, gmp, libsigsegv, meson, ncurses, ninja
-, openssl, pkg-config, re2c, zlib
-}:
-
-stdenv.mkDerivation rec {
-  pname = "urbit";
-  version = "0.7.3";
-
-  src = fetchFromGitHub {
+{
+  pkgs,
+  callPackage,
+  fetchFromGitHub,
+  curlMinimal,
+  openssl,
+  zlib,
+  lib,
+  stdenv,
+}: let
+  fetchGitHubLFS = callPackage ./fetch-github-lfs.nix {};
+  urbit-src = fetchFromGitHub {
     owner = "urbit";
     repo = "urbit";
-    rev = "v${version}";
-    sha256 = "192843pjzh8z55fd0x70m3l1vncmixljia3nphgn7j7x4976xkp2";
-    fetchSubmodules = true;
-  };
-
-  nativeBuildInputs = [ pkg-config ninja meson ];
-  buildInputs = [ curl git gmp libsigsegv ncurses openssl re2c zlib ];
-
-  postPatch = ''
-    patchShebangs .
-  '';
-
-  meta = with lib; {
-    description = "An operating function";
-    homepage = "https://urbit.org";
-    license = licenses.mit;
-    maintainers = with maintainers; [ mudri ];
-    platforms = with platforms; linux;
-  };
-}
+    rev = "urbit-v1.15";
+    hash = "sha256-YHl4aPJglUIQ6mrLWSUU7gNJn9DjeCwNBCCUkDfX2iw=";
+  };
+  sources = import ./sources.nix {};
+  ca-bundle = callPackage ./ca-bundle.nix {};
+  ent = callPackage ./ent.nix {
+    inherit urbit-src;
+  };
+  libaes_siv = callPackage ./libaes_siv {
+    inherit sources;
+  };
+  murmur3 = callPackage ./murmur3.nix {
+    inherit sources;
+  };
+  ivory = callPackage ./pill/ivory.nix {
+    arvo = false;
+    solid = false;
+    urbit = false;
+    bootFakeShip = false;
+    inherit urbit-src;
+    inherit fetchGitHubLFS;
+  };
+  openssl-static-osx = openssl;
+  softfloat3 = callPackage ./softfloat3.nix {
+    inherit sources;
+  };
+  optionalList = xs: if xs == null then [ ] else xs;
+  curlUrbit = curlMinimal.override {
+    http2Support = false;
+    scpSupport = false;
+    gssSupport = false;
+    ldapSupport = false;
+    brotliSupport = false;
+  };
+  h2o = pkgs.h2o.overrideAttrs (_attrs: {
+    version = sources.h2o.rev;
+    src = sources.h2o;
+    outputs = [ "out" "dev" "lib" ];
+    meta.platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  });
+  libsigsegv = pkgs.libsigsegv.overrideAttrs (attrs: {
+    patches = optionalList attrs.patches ++ [
+      ./libsigsegv/disable-stackvma_fault-linux-arm.patch
+      ./libsigsegv/disable-stackvma_fault-linux-i386.patch
+    ];
+  });
+  lmdb = pkgs.lmdb.overrideAttrs (attrs: {
+    patches =
+      optionalList attrs.patches ++ lib.optional stdenv.isDarwin [
+        ./pkgs/lmdb/darwin-fsync.patch
+      ];
+  });
+  zlib-static-osx = zlib;
+  urbit = callPackage ./urbit.nix {
+    inherit urbit-src libsigsegv curlUrbit zlib-static-osx h2o lmdb;
+    inherit ent openssl-static-osx ca-bundle ivory murmur3 softfloat3 urcrypt;
+  };
+  urcrypt = callPackage ./urcrypt.nix {
+    inherit urbit-src;
+    inherit openssl-static-osx libaes_siv;
+  }; #TODO enableStatic
+in urbit
diff --git a/pkgs/misc/urbit/ent.nix b/pkgs/misc/urbit/ent.nix
new file mode 100644
index 000000000000..4d4e7230ae55
--- /dev/null
+++ b/pkgs/misc/urbit/ent.nix
@@ -0,0 +1,14 @@
+{ urbit-src, lib, stdenv, enableParallelBuilding ? true }:
+
+stdenv.mkDerivation {
+  name = "ent";
+  src = lib.cleanSource "${urbit-src}/pkg/ent";
+
+  postPatch = ''
+    patchShebangs ./configure
+  '';
+
+  installFlags = [ "PREFIX=$(out)" ];
+
+  inherit enableParallelBuilding;
+}
diff --git a/pkgs/misc/urbit/fetch-github-lfs.nix b/pkgs/misc/urbit/fetch-github-lfs.nix
new file mode 100644
index 000000000000..a7f782a70537
--- /dev/null
+++ b/pkgs/misc/urbit/fetch-github-lfs.nix
@@ -0,0 +1,107 @@
+{ lib, stdenvNoCC, runCommandLocal, cacert, curl, jq }:
+
+{ src
+# `name` shouldn't use `baseNameOf` otherwise we'll
+# get `is not allowed to refer to a store path` errors.
+, name ? baseNameOf src, owner ? "urbit", repo ? "urbit"
+, preferLocalBuild ? true }:
+
+assert builtins.isPath src;
+
+let
+
+  # Parse the first 7 characters of the supplied `src` path for the required
+  # `version` key as defined by the lfs specification:
+  # https://github.com/git-lfs/git-lfs/blob/master/docs/spec.md
+  #
+  # If `version` exists we assume we're dealing with a lfs pointer and parse
+  # the `oid` and `size` from the pointer and write these into a JSON object.
+  #
+  # If the first 7 characters are unrecognised we assume the path is a binary
+  # file and set both `oid` and `size` to `null`.
+  #
+  # The `oid` and `size` are then JSON decoded into an expression to use
+  # as the fixed-output derivation's `sha256 = oid`, and to form a download
+  # operation payload to request the actual lfs blob's real url.
+  pointer = builtins.fromJSON (builtins.readFile
+    (runCommandLocal "lfs-pointer-${name}" { } ''
+      oid="null"
+      size="null"
+
+      if [[ "$(head -c 7 "${src}")" != "version" ]]; then
+        header "lfs ${src} is a binary blob, skipping"
+      else
+        header "reading lfs pointer from ${src}"
+
+        contents=($(awk '{print $2}' "${src}"))
+        oid="''${contents[1]#sha256:}"
+        size="''${contents[2]}"
+      fi
+
+      cat <<EOF > "$out"
+      {"oid": "$oid", "size": $size}
+      EOF
+    ''));
+
+  downloadUrl =
+    "https://github.com/${owner}/${repo}.git/info/lfs/objects/batch";
+
+  # Encode `oid` and `size` into a download operation per:
+  # https://github.com/git-lfs/git-lfs/blob/master/docs/api/batch.md
+  #
+  # This is done using toJSON to avoid bash quotation issues.
+  downloadPayload = builtins.toJSON {
+    operation = "download";
+    objects = [ pointer ];
+  };
+
+  # Define a fixed-output derivation using the lfs pointer's `oid` as the
+  # expected sha256 output hash, if `oid` is not null.
+  #
+
+  # 1. Request the actual url of the binary file from the lfs batch api.
+  # 2. Download the binary file contents to `$out`.
+  download = stdenvNoCC.mkDerivation {
+    name = "lfs-blob-${name}";
+    nativeBuildInputs = [ curl jq ];
+    phases = [ "installPhase" ];
+    installPhase = ''
+      curl=(
+          curl
+          --location
+          --max-redirs 20
+          --retry 3
+          --disable-epsv
+          --cookie-jar cookies
+          $NIX_CURL_FLAGS
+        )
+
+      header "reading lfs metadata from ${downloadUrl}"
+
+      href=$("''${curl[@]}" \
+        -d '${downloadPayload}' \
+        -H 'Accept: application/vnd.git-lfs+json' \
+        '${downloadUrl}' \
+          | jq -r '.objects[0].actions.download.href')
+
+      header "download lfs data from remote"
+
+      # Pozor/Achtung: the href contains credential and signature information, 
+      # so we avoid echoing it to stdout/err.
+      "''${curl[@]}" -s --output "$out" "$href"
+    '';
+
+    impureEnvVars = lib.fetchers.proxyImpureEnvVars;
+
+    SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
+
+    outputHashAlgo = "sha256";
+    outputHashMode = "flat";
+    outputHash = pointer.oid;
+
+    inherit preferLocalBuild;
+  };
+
+  # If `pointer.oid` is null then supplied the `src` must be a binary
+  # blob and can be returned directly.
+in if pointer.oid == null || pointer.size == null then src else download
diff --git a/pkgs/misc/urbit/libaes_siv/cmakefiles_static.patch b/pkgs/misc/urbit/libaes_siv/cmakefiles_static.patch
new file mode 100644
index 000000000000..7b7c71b25ea3
--- /dev/null
+++ b/pkgs/misc/urbit/libaes_siv/cmakefiles_static.patch
@@ -0,0 +1,34 @@
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -5,6 +5,8 @@ if("${CMAKE_BUILD_TYPE}" STREQUAL "")
+ set(CMAKE_BUILD_TYPE Release)
+ endif("${CMAKE_BUILD_TYPE}" STREQUAL "")
+ 
++option(BUILD_SHARED_LIBS "Build shared libraries" ON)
++
+ include(GNUInstallDirs)
+ 
+ # Warning: don't use the UB sanitizer in production builds. It can introduce timing side-channels
+@@ -31,10 +33,12 @@ endif(NOT DISABLE_DOCS)
+ configure_file(config.h.in config.h)
+ include_directories(${CMAKE_CURRENT_BINARY_DIR})
+ 
++if(BUILD_SHARED_LIBS)
+ add_library(aes_siv SHARED aes_siv.c)
+ target_include_directories(aes_siv PUBLIC ${OPENSSL_INCLUDE_DIR})
+ target_link_libraries(aes_siv ${OPENSSL_CRYPTO_LIBRARY})
+ set_target_properties(aes_siv PROPERTIES VERSION "1.0.1" SOVERSION 1)
++endif()
+ 
+ add_library(aes_siv_static STATIC aes_siv.c)
+ target_include_directories(aes_siv_static PUBLIC ${OPENSSL_INCLUDE_DIR})
+@@ -63,7 +67,9 @@ endif(ENABLE_SANITIZER)
+ add_executable(bench EXCLUDE_FROM_ALL bench.c)
+ target_link_libraries(bench aes_siv_static)
+ 
++if(BUILD_SHARED_LIBS)
+ install(TARGETS aes_siv LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR})
++endif()
+ install(TARGETS aes_siv_static ARCHIVE DESTINATION ${CMAKE_INSTALL_LIBDIR})
+ install(FILES aes_siv.h DESTINATION ${CMAKE_INSTALL_INCLUDEDIR})
+ 
diff --git a/pkgs/misc/urbit/libaes_siv/default.nix b/pkgs/misc/urbit/libaes_siv/default.nix
new file mode 100644
index 000000000000..287083351219
--- /dev/null
+++ b/pkgs/misc/urbit/libaes_siv/default.nix
@@ -0,0 +1,17 @@
+{ stdenv, sources, cmake, openssl, enableParallelBuilding ? true }:
+
+stdenv.mkDerivation {
+  name = "libaes_siv";
+  version = sources.libaes_siv.rev;
+  src = sources.libaes_siv;
+  patches = [ ./cmakefiles_static.patch ];
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ openssl ];
+
+  cmakeFlags = [
+    "-DBUILD_SHARED_LIBS=OFF"
+  ];
+
+  inherit enableParallelBuilding;
+}
diff --git a/pkgs/misc/urbit/libsigsegv/disable-stackvma_fault-linux-arm.patch b/pkgs/misc/urbit/libsigsegv/disable-stackvma_fault-linux-arm.patch
new file mode 100644
index 000000000000..56d2b4b75707
--- /dev/null
+++ b/pkgs/misc/urbit/libsigsegv/disable-stackvma_fault-linux-arm.patch
@@ -0,0 +1,11 @@
+--- a/src/fault-linux-arm.h
++++ b/src/fault-linux-arm.h
+@@ -17,6 +17,8 @@
+ 
+ #include "fault-posix-ucontext.h"
+ 
++#define HAVE_STACKVMA 0
++
+ #if defined(__aarch64__) || defined(__ARM_64BIT_STATE) || defined(__ARM_PCS_AAPCS64) /* 64-bit */
+ 
+ /* See glibc/sysdeps/unix/sysv/linux/aarch64/sys/ucontext.h.
diff --git a/pkgs/misc/urbit/libsigsegv/disable-stackvma_fault-linux-i386.patch b/pkgs/misc/urbit/libsigsegv/disable-stackvma_fault-linux-i386.patch
new file mode 100644
index 000000000000..9d7d03bd1601
--- /dev/null
+++ b/pkgs/misc/urbit/libsigsegv/disable-stackvma_fault-linux-i386.patch
@@ -0,0 +1,11 @@
+--- a/src/fault-linux-i386.h
++++ b/src/fault-linux-i386.h
+@@ -18,6 +18,8 @@
+ 
+ #include "fault-posix-ucontext.h"
+ 
++#define HAVE_STACKVMA 0
++
+ #if defined __x86_64__
+ /* 64 bit registers */
+ 
diff --git a/pkgs/misc/urbit/lmdb/darwin-fsync.patch b/pkgs/misc/urbit/lmdb/darwin-fsync.patch
new file mode 100644
index 000000000000..961b8a1ffd87
--- /dev/null
+++ b/pkgs/misc/urbit/lmdb/darwin-fsync.patch
@@ -0,0 +1,13 @@
+diff --git a/libraries/liblmdb/mdb.c b/libraries/liblmdb/mdb.c
+index fe65e30..0070215 100644
+--- a/libraries/liblmdb/mdb.c
++++ b/libraries/liblmdb/mdb.c
+@@ -2526,7 +2526,7 @@ mdb_env_sync(MDB_env *env, int force)
+ 					rc = ErrCode();
+ 			} else
+ #endif
+-			if (MDB_FDATASYNC(env->me_fd))
++			if (fcntl(env->me_fd, F_FULLFSYNC, 0))
+ 				rc = ErrCode();
+ 		}
+ 	}
diff --git a/pkgs/misc/urbit/murmur3.nix b/pkgs/misc/urbit/murmur3.nix
new file mode 100644
index 000000000000..abac84c95c6b
--- /dev/null
+++ b/pkgs/misc/urbit/murmur3.nix
@@ -0,0 +1,17 @@
+{ stdenv, sources }:
+
+stdenv.mkDerivation {
+  pname = "murmur3";
+  version = sources.murmur3.rev;
+  src = sources.murmur3;
+
+  buildPhase = ''
+    $CC -fPIC -O3 -o murmur3.o -c $src/murmur3.c
+  '';
+
+  installPhase = ''
+    mkdir -p $out/{lib,include}
+    $AR rcs $out/lib/libmurmur3.a murmur3.o
+    cp $src/*.h $out/include/
+  '';
+}
diff --git a/pkgs/misc/urbit/pill/ivory.nix b/pkgs/misc/urbit/pill/ivory.nix
new file mode 100644
index 000000000000..32a97a7d28f8
--- /dev/null
+++ b/pkgs/misc/urbit/pill/ivory.nix
@@ -0,0 +1,42 @@
+{ urbit-src, lib, stdenvNoCC, fetchGitHubLFS, bootFakeShip, solid, urbit, arvo, curl, xxd
+, withRopsten ? false }:
+
+let
+
+  lfs = fetchGitHubLFS { src = /. + builtins.unsafeDiscardStringContext "${urbit-src}/bin/ivory.pill"; };
+
+in {
+  build = import ./builder.nix {
+    inherit stdenvNoCC urbit curl;
+
+    name = "ivory" + lib.optionalString withRopsten "-ropsten";
+    builder = ./ivory.sh;
+    arvo = if withRopsten then arvo.ropsten else arvo;
+    pier = bootFakeShip {
+      inherit urbit;
+
+      pill = solid.lfs;
+      ship = "zod";
+    };
+  };
+
+  # The hexdump of the `.lfs` pill contents as a C header.
+  header = stdenvNoCC.mkDerivation {
+    name = "ivory-header";
+    src = lfs;
+    nativeBuildInputs = [ xxd ];
+    phases = [ "installPhase" ];
+
+    installPhase = ''
+      file=u3_Ivory.pill
+
+      header "writing $file"
+
+      mkdir -p $out/include
+      cat $src > $file
+      xxd -i $file > $out/include/ivory_impl.h
+    '';
+
+    preferLocalBuild = true;
+  };
+} // lib.optionalAttrs (!withRopsten) { inherit lfs; }
diff --git a/pkgs/misc/urbit/pill/ivory.sh b/pkgs/misc/urbit/pill/ivory.sh
new file mode 100644
index 000000000000..cd44c52fa7a0
--- /dev/null
+++ b/pkgs/misc/urbit/pill/ivory.sh
@@ -0,0 +1,40 @@
+source $stdenv/setup
+
+set -euo pipefail
+
+cp -r $src ./pier
+chmod -R u+rw ./pier
+
+urbit -d ./pier
+
+cleanup () {
+  if [ -f ./pier/.vere.lock ]; then
+    kill $(< ./pier/.vere.lock) || true
+  fi
+}
+
+trap cleanup EXIT
+
+header "running +ivory"
+
+port=$(cat ./pier/.http.ports | grep loopback | tr -s ' ' '\n' | head -n 1)
+
+lensa() {
+  # -f elided, this can hit server-side timeouts
+  curl -s                                                              \
+    --data "{\"source\":{\"dojo\":\"$2\"},\"sink\":{\"app\":\"$1\"}}"  \
+    "http://localhost:$port" | xargs printf %s | sed 's/\\n/\n/g'
+}
+
+lensf() {
+  # -f elided, this can hit server-side timeouts
+  d=$(echo $1 | sed 's/\./\//g')
+  curl -sJO                                                                   \
+    --data "{\"source\":{\"dojo\":\"$2\"},\"sink\":{\"output-pill\":\"$d\"}}" \
+    "http://localhost:$port"
+}
+
+lensf ivory.pill '+ivory'
+lensa hood '+hood/exit'
+
+stopNest
diff --git a/pkgs/misc/urbit/softfloat3.nix b/pkgs/misc/urbit/softfloat3.nix
new file mode 100644
index 000000000000..cae76a36620d
--- /dev/null
+++ b/pkgs/misc/urbit/softfloat3.nix
@@ -0,0 +1,28 @@
+{ stdenv, sources, enableParallelBuilding ? true }:
+
+stdenv.mkDerivation {
+  pname = "softfloat3";
+  version = sources.softfloat3.rev;
+  src = sources.softfloat3;
+
+  postPatch = ''
+    for f in $(find build -type f -name 'Makefile'); do
+      substituteInPlace $f \
+        --replace 'gcc' '$(CC)' \
+        --replace 'ar crs' '$(AR) crs'
+    done
+  '';
+
+  preBuild = ''
+    cd build/Linux-x86_64-GCC 
+  '';
+
+  installPhase = ''
+    mkdir -p $out/{lib,include}
+    cp $src/source/include/*.h $out/include/
+    cp softfloat.a $out/lib/libsoftfloat3.a
+  '';
+
+  inherit enableParallelBuilding;
+}
+
diff --git a/pkgs/misc/urbit/sources.json b/pkgs/misc/urbit/sources.json
new file mode 100644
index 000000000000..86a17da1efa7
--- /dev/null
+++ b/pkgs/misc/urbit/sources.json
@@ -0,0 +1,123 @@
+{
+    "h2o": {
+        "branch": "master",
+        "description": "H2O - the optimized HTTP/1, HTTP/2, HTTP/3 server",
+        "homepage": "https://h2o.examp1e.net",
+        "owner": "h2o",
+        "pmnsh": {
+            "compat": {
+                "mingw": {
+                    "prepare": "cmake -G\"MSYS Makefiles\" -DCMAKE_INSTALL_PREFIX=. ."
+                },
+                "openbsd": {
+                    "prepare": "cmake -DOPENSSL_ROOT_DIR=`readlink -f ../openssl/build` ."
+                }
+            },
+            "include": "include",
+            "make": "libh2o",
+            "prepare": "cmake ."
+        },
+        "repo": "h2o",
+        "rev": "v2.2.6",
+        "sha256": "0qni676wqvxx0sl0pw9j0ph7zf2krrzqc1zwj73mgpdnsr8rsib7",
+        "type": "tarball",
+        "url": "https://github.com/h2o/h2o/archive/v2.2.6.tar.gz",
+        "url_template": "https://github.com/<owner>/<repo>/archive/<rev>.tar.gz"
+    },
+    "libaes_siv": {
+        "branch": "master",
+        "description": null,
+        "homepage": null,
+        "owner": "dfoxfranke",
+        "pmnsh": {
+            "compat": {
+                "m1brew": {
+                    "make": "install CFLAGS=$(pkg-config --cflags openssl)",
+                    "prepare": "cmake ."
+                },
+                "mingw": {
+                    "make": "aes_siv_static",
+                    "prepare": "cmake -G\"MSYS Makefiles\" -DDISABLE_DOCS:BOOL=ON ."
+                },
+                "openbsd": {
+                    "make": "aes_siv_static",
+                    "prepare": "cmake -DDISABLE_DOCS:BOOL=ON -DOPENSSL_ROOT_DIR=`readlink -f ../openssl/build` ."
+                }
+            }
+        },
+        "repo": "libaes_siv",
+        "rev": "9681279cfaa6e6399bb7ca3afbbc27fc2e19df4b",
+        "sha256": "1g4wy0m5wpqx7z6nillppkh5zki9fkx9rdw149qcxh7mc5vlszzi",
+        "type": "tarball",
+        "url": "https://github.com/dfoxfranke/libaes_siv/archive/9681279cfaa6e6399bb7ca3afbbc27fc2e19df4b.tar.gz",
+        "url_template": "https://github.com/<owner>/<repo>/archive/<rev>.tar.gz"
+    },
+    "murmur3": {
+        "branch": "master",
+        "description": null,
+        "homepage": null,
+        "owner": "urbit",
+        "pmnsh": {
+            "make": "static"
+        },
+        "repo": "murmur3",
+        "rev": "71a75d57ca4e7ca0f7fc2fd84abd93595b0624ca",
+        "sha256": "0k7jq2nb4ad9ajkr6wc4w2yy2f2hkwm3nkbj2pklqgwsg6flxzwg",
+        "type": "tarball",
+        "url": "https://github.com/urbit/murmur3/archive/71a75d57ca4e7ca0f7fc2fd84abd93595b0624ca.tar.gz",
+        "url_template": "https://github.com/<owner>/<repo>/archive/<rev>.tar.gz"
+    },
+    "niv": {
+        "branch": "master",
+        "description": "Easy dependency management for Nix projects",
+        "homepage": "https://github.com/nmattia/niv",
+        "owner": "nmattia",
+        "repo": "niv",
+        "rev": "9d35b9e4837ab88517210b1701127612c260eccf",
+        "sha256": "0q50xhnm8g2yfyakrh0nly4swyygxpi0a8cb9gp65wcakcgvzvdh",
+        "type": "tarball",
+        "url": "https://github.com/nmattia/niv/archive/9d35b9e4837ab88517210b1701127612c260eccf.tar.gz",
+        "url_template": "https://github.com/<owner>/<repo>/archive/<rev>.tar.gz"
+    },
+    "nixpkgs": {
+        "branch": "master",
+        "description": "Nix Packages collection",
+        "homepage": "",
+        "owner": "NixOS",
+        "repo": "nixpkgs",
+        "rev": "376d67e1cd05d5ac8a64a3f47f17b80fb6394792",
+        "sha256": "1l4ai1dppwdbkkjbvnavsivr5kx00b3q8640pilpnifskfmfc8mp",
+        "type": "tarball",
+        "url": "https://github.com/NixOS/nixpkgs/archive/376d67e1cd05d5ac8a64a3f47f17b80fb6394792.tar.gz",
+        "url_template": "https://github.com/<owner>/<repo>/archive/<rev>.tar.gz"
+    },
+    "softfloat3": {
+        "branch": "master",
+        "description": null,
+        "homepage": null,
+        "owner": "urbit",
+        "pmnsh": {
+            "compat": {
+                "m1brew": {
+                    "lib": "build/template-FAST_INT64",
+                    "make": "-C build/template-FAST_INT64 libsoftfloat3.a"
+                },
+                "mingw": {
+                    "lib": "build/Win64-MinGW-w64",
+                    "make": "-C build/Win64-MinGW-w64 libsoftfloat3.a"
+                },
+                "openbsd": {
+                    "lib": "build/template-FAST_INT64",
+                    "make": "-C build/template-FAST_INT64 libsoftfloat3.a"
+                }
+            },
+            "include": "source/include"
+        },
+        "repo": "berkeley-softfloat-3",
+        "rev": "ec4c7e31b32e07aad80e52f65ff46ac6d6aad986",
+        "sha256": "1lz4bazbf7lns1xh8aam19c814a4n4czq5xsq5rmi9sgqw910339",
+        "type": "tarball",
+        "url": "https://github.com/urbit/berkeley-softfloat-3/archive/ec4c7e31b32e07aad80e52f65ff46ac6d6aad986.tar.gz",
+        "url_template": "https://github.com/<owner>/<repo>/archive/<rev>.tar.gz"
+    }
+}
diff --git a/pkgs/misc/urbit/sources.nix b/pkgs/misc/urbit/sources.nix
new file mode 100644
index 000000000000..1938409dddb0
--- /dev/null
+++ b/pkgs/misc/urbit/sources.nix
@@ -0,0 +1,174 @@
+# This file has been generated by Niv.
+
+let
+
+  #
+  # The fetchers. fetch_<type> fetches specs of type <type>.
+  #
+
+  fetch_file = pkgs: name: spec:
+    let
+      name' = sanitizeName name + "-src";
+    in
+      if spec.builtin or true then
+        builtins_fetchurl { inherit (spec) url sha256; name = name'; }
+      else
+        pkgs.fetchurl { inherit (spec) url sha256; name = name'; };
+
+  fetch_tarball = pkgs: name: spec:
+    let
+      name' = sanitizeName name + "-src";
+    in
+      if spec.builtin or true then
+        builtins_fetchTarball { name = name'; inherit (spec) url sha256; }
+      else
+        pkgs.fetchzip { name = name'; inherit (spec) url sha256; };
+
+  fetch_git = name: spec:
+    let
+      ref =
+        if spec ? ref then spec.ref else
+          if spec ? branch then "refs/heads/${spec.branch}" else
+            if spec ? tag then "refs/tags/${spec.tag}" else
+              abort "In git source '${name}': Please specify `ref`, `tag` or `branch`!";
+    in
+      builtins.fetchGit { url = spec.repo; inherit (spec) rev; inherit ref; };
+
+  fetch_local = spec: spec.path;
+
+  fetch_builtin-tarball = name: throw
+    ''[${name}] The niv type "builtin-tarball" is deprecated. You should instead use `builtin = true`.
+        $ niv modify ${name} -a type=tarball -a builtin=true'';
+
+  fetch_builtin-url = name: throw
+    ''[${name}] The niv type "builtin-url" will soon be deprecated. You should instead use `builtin = true`.
+        $ niv modify ${name} -a type=file -a builtin=true'';
+
+  #
+  # Various helpers
+  #
+
+  # https://github.com/NixOS/nixpkgs/pull/83241/files#diff-c6f540a4f3bfa4b0e8b6bafd4cd54e8bR695
+  sanitizeName = name:
+    (
+      concatMapStrings (s: if builtins.isList s then "-" else s)
+        (
+          builtins.split "[^[:alnum:]+._?=-]+"
+            ((x: builtins.elemAt (builtins.match "\\.*(.*)" x) 0) name)
+        )
+    );
+
+  # The set of packages used when specs are fetched using non-builtins.
+  mkPkgs = sources: system:
+    let
+      sourcesNixpkgs =
+        import (builtins_fetchTarball { inherit (sources.nixpkgs) url sha256; }) { inherit system; };
+      hasNixpkgsPath = builtins.any (x: x.prefix == "nixpkgs") builtins.nixPath;
+      hasThisAsNixpkgsPath = <nixpkgs> == ./.;
+    in
+      if builtins.hasAttr "nixpkgs" sources
+      then sourcesNixpkgs
+      else if hasNixpkgsPath && ! hasThisAsNixpkgsPath then
+        import <nixpkgs> {}
+      else
+        abort
+          ''
+            Please specify either <nixpkgs> (through -I or NIX_PATH=nixpkgs=...) or
+            add a package called "nixpkgs" to your sources.json.
+          '';
+
+  # The actual fetching function.
+  fetch = pkgs: name: spec:
+
+    if ! builtins.hasAttr "type" spec then
+      abort "ERROR: niv spec ${name} does not have a 'type' attribute"
+    else if spec.type == "file" then fetch_file pkgs name spec
+    else if spec.type == "tarball" then fetch_tarball pkgs name spec
+    else if spec.type == "git" then fetch_git name spec
+    else if spec.type == "local" then fetch_local spec
+    else if spec.type == "builtin-tarball" then fetch_builtin-tarball name
+    else if spec.type == "builtin-url" then fetch_builtin-url name
+    else
+      abort "ERROR: niv spec ${name} has unknown type ${builtins.toJSON spec.type}";
+
+  # If the environment variable NIV_OVERRIDE_${name} is set, then use
+  # the path directly as opposed to the fetched source.
+  replace = name: drv:
+    let
+      saneName = stringAsChars (c: if isNull (builtins.match "[a-zA-Z0-9]" c) then "_" else c) name;
+      ersatz = builtins.getEnv "NIV_OVERRIDE_${saneName}";
+    in
+      if ersatz == "" then drv else
+        # this turns the string into an actual Nix path (for both absolute and
+        # relative paths)
+        if builtins.substring 0 1 ersatz == "/" then /. + ersatz else /. + builtins.getEnv "PWD" + "/${ersatz}";
+
+  # Ports of functions for older nix versions
+
+  # a Nix version of mapAttrs if the built-in doesn't exist
+  mapAttrs = builtins.mapAttrs or (
+    f: set: with builtins;
+    listToAttrs (map (attr: { name = attr; value = f attr set.${attr}; }) (attrNames set))
+  );
+
+  # https://github.com/NixOS/nixpkgs/blob/0258808f5744ca980b9a1f24fe0b1e6f0fecee9c/lib/lists.nix#L295
+  range = first: last: if first > last then [] else builtins.genList (n: first + n) (last - first + 1);
+
+  # https://github.com/NixOS/nixpkgs/blob/0258808f5744ca980b9a1f24fe0b1e6f0fecee9c/lib/strings.nix#L257
+  stringToCharacters = s: map (p: builtins.substring p 1 s) (range 0 (builtins.stringLength s - 1));
+
+  # https://github.com/NixOS/nixpkgs/blob/0258808f5744ca980b9a1f24fe0b1e6f0fecee9c/lib/strings.nix#L269
+  stringAsChars = f: s: concatStrings (map f (stringToCharacters s));
+  concatMapStrings = f: list: concatStrings (map f list);
+  concatStrings = builtins.concatStringsSep "";
+
+  # https://github.com/NixOS/nixpkgs/blob/8a9f58a375c401b96da862d969f66429def1d118/lib/attrsets.nix#L331
+  optionalAttrs = cond: as: if cond then as else {};
+
+  # fetchTarball version that is compatible between all the versions of Nix
+  builtins_fetchTarball = { url, name ? null, sha256 }@attrs:
+    let
+      inherit (builtins) lessThan nixVersion fetchTarball;
+    in
+      if lessThan nixVersion "1.12" then
+        fetchTarball ({ inherit url; } // (optionalAttrs (!isNull name) { inherit name; }))
+      else
+        fetchTarball attrs;
+
+  # fetchurl version that is compatible between all the versions of Nix
+  builtins_fetchurl = { url, name ? null, sha256 }@attrs:
+    let
+      inherit (builtins) lessThan nixVersion fetchurl;
+    in
+      if lessThan nixVersion "1.12" then
+        fetchurl ({ inherit url; } // (optionalAttrs (!isNull name) { inherit name; }))
+      else
+        fetchurl attrs;
+
+  # Create the final "sources" from the config
+  mkSources = config:
+    mapAttrs (
+      name: spec:
+        if builtins.hasAttr "outPath" spec
+        then abort
+          "The values in sources.json should not have an 'outPath' attribute"
+        else
+          spec // { outPath = replace name (fetch config.pkgs name spec); }
+    ) config.sources;
+
+  # The "config" used by the fetchers
+  mkConfig =
+    { sourcesFile ? if builtins.pathExists ./sources.json then ./sources.json else null
+    , sources ? if isNull sourcesFile then {} else builtins.fromJSON (builtins.readFile sourcesFile)
+    , system ? builtins.currentSystem
+    , pkgs ? mkPkgs sources system
+    }: rec {
+      # The sources, i.e. the attribute set of spec name to spec
+      inherit sources;
+
+      # The "pkgs" (evaluated nixpkgs) to use for e.g. non-builtin fetchers
+      inherit pkgs;
+    };
+
+in
+mkSources (mkConfig {}) // { __functor = _: settings: mkSources (mkConfig settings); }
diff --git a/pkgs/misc/urbit/urbit.nix b/pkgs/misc/urbit/urbit.nix
new file mode 100644
index 000000000000..ac5924107cb7
--- /dev/null
+++ b/pkgs/misc/urbit/urbit.nix
@@ -0,0 +1,87 @@
+{ lib, stdenv, coreutils, pkgconfig                      # build/env
+, cacert, ca-bundle, ivory                               # codegen
+, curlUrbit, ent, gmp, h2o, libsigsegv, libuv, lmdb      # libs
+, murmur3, openssl, openssl-static-osx, softfloat3       #
+, urcrypt, zlib, zlib-static-osx                         #
+, enableStatic           ? stdenv.hostPlatform.isStatic  # opts
+, enableDebug            ? false
+, verePace               ? ""
+, doCheck                ? true
+, enableParallelBuilding ? true
+, dontStrip              ? true
+, urbit-src }:
+
+let
+
+  src = lib.cleanSource "${urbit-src}/pkg/urbit";
+
+  version = builtins.readFile "${src}/version";
+
+  # See https://github.com/urbit/urbit/issues/5561
+  oFlags =
+    if stdenv.isDarwin
+    then (if enableDebug then [ "-O0" "-g" ] else [ "-O3" ])
+    else [ (if enableDebug then "-O0" else "-O3") "-g" ];
+
+in stdenv.mkDerivation {
+  inherit src version;
+
+  pname = "urbit" + lib.optionalString enableDebug "-debug"
+    + lib.optionalString enableStatic "-static";
+
+  nativeBuildInputs = [ pkgconfig ];
+
+  buildInputs = [
+    cacert
+    ca-bundle
+    curlUrbit
+    ent
+    gmp
+    h2o
+    ivory.header
+    libsigsegv
+    libuv
+    lmdb
+    murmur3
+    (if stdenv.isDarwin && enableStatic then openssl-static-osx else openssl)
+    softfloat3
+    urcrypt
+    (if stdenv.isDarwin && enableStatic then zlib-static-osx else zlib)
+  ];
+
+  # Ensure any `/usr/bin/env bash` shebang is patched.
+  postPatch = ''
+    patchShebangs ./configure
+  '';
+
+  checkTarget = "test";
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp ./build/urbit $out/bin/urbit
+  '';
+
+  dontDisableStatic = enableStatic;
+
+  configureFlags = if enableStatic
+    then [ "--disable-shared" "--enable-static" ]
+    else [];
+
+  # CFLAGS = oFlags ++ lib.optionals (!enableDebug) [ "-Werror" ];
+  CFLAGS = oFlags ++ lib.optionals (!enableDebug) [ "" ];
+
+  MEMORY_DEBUG = enableDebug;
+  CPU_DEBUG = enableDebug;
+  EVENT_TIME_DEBUG = false;
+  VERE_PACE = if enableStatic then verePace else "";
+
+  # See https://github.com/NixOS/nixpkgs/issues/18995
+  hardeningDisable = lib.optionals enableDebug [ "all" ];
+
+  inherit enableParallelBuilding doCheck dontStrip;
+
+  meta = {
+    debug = enableDebug;
+    arguments = lib.optionals enableDebug [ "-g" ];
+  };
+}
diff --git a/pkgs/misc/urbit/urcrypt.nix b/pkgs/misc/urbit/urcrypt.nix
new file mode 100644
index 000000000000..3c6c4f366c74
--- /dev/null
+++ b/pkgs/misc/urbit/urcrypt.nix
@@ -0,0 +1,21 @@
+{ urbit-src, stdenv, autoreconfHook, pkgconfig
+, libaes_siv, openssl, openssl-static-osx, secp256k1
+, enableStatic ? stdenv.hostPlatform.isStatic }:
+
+stdenv.mkDerivation rec {
+  name = "urcrypt";
+  src  = "${urbit-src}/pkg/urcrypt";
+
+  # XX why are these required for darwin?
+  dontDisableStatic = enableStatic;
+
+  configureFlags = if enableStatic
+    then [ "--disable-shared" "--enable-static" ]
+    else [];
+
+  nativeBuildInputs =
+    [ autoreconfHook pkgconfig ];
+
+  propagatedBuildInputs =
+    [ openssl secp256k1 libaes_siv ];
+}
