From: "williamvds" <william@williamvds.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] pihole-ftl: init at 5.25.1
Date: Wed, 05 Apr 2023 21:41:45 +0000
Message-ID: <224881.patch.19c7cb505c4f@nixpkgs.nixlore.dev>
In-Reply-To: <224881@nixpkgs.nixlore.dev>
References: <224881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224881/commits/19c7cb505c4f7eeabb4c006ad85dfc684a78decc
X-GitHub-Login: averyvigolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Include a patch which removes the termcap linking. Without this patch,
pihole-ftl fails to link with the following error:

> /nix/store/fhzz4yrdy17czwc9i4swhlpcp445inzb-binutils-2.40/bin/ld: shell.c:(.text+0x2e282): undefined reference to `stifle_history'
> /nix/store/fhzz4yrdy17czwc9i4swhlpcp445inzb-binutils-2.40/bin/ld: shell.c:(.text+0x2e28a): undefined reference to `write_history'
> /nix/store/fhzz4yrdy17czwc9i4swhlpcp445inzb-binutils-2.40/bin/ld: shell.c:(.text+0x2e886): undefined reference to `read_history'
> /nix/store/fhzz4yrdy17czwc9i4swhlpcp445inzb-binutils-2.40/bin/ld: database/CMakeFiles/sqlite3.dir/shell.c.o: in function `readline_completion':
> shell.c:(.text+0x7792): undefined reference to `rl_completion_matches'
> /nix/store/fhzz4yrdy17czwc9i4swhlpcp445inzb-binutils-2.40/bin/ld: warning: creating DT_TEXTREL in a PIE
> collect2: error: ld returned 1 exit status

Also remove the reference to `/opt/pihole/libs`, to prevent non-sandboxed paths
from being accessed at build time.

Co-Authored-By: JamieMagee <jamie.magee@gmail.com>
Co-Authored-By: nuxeh <1516017+nuxeh@users.noreply.github.com>
---
 .../0000-fix-readline-linking.patch           | 35 ++++++++++
 .../0001-remove-fortify-source.patch          | 11 +++
 .../pihole-ftl/0002-fix-use-after-free.patch  | 17 +++++
 pkgs/by-name/pi/pihole-ftl/package.nix        | 69 +++++++++++++++++++
 4 files changed, 132 insertions(+)
 create mode 100644 pkgs/by-name/pi/pihole-ftl/0000-fix-readline-linking.patch
 create mode 100644 pkgs/by-name/pi/pihole-ftl/0001-remove-fortify-source.patch
 create mode 100644 pkgs/by-name/pi/pihole-ftl/0002-fix-use-after-free.patch
 create mode 100644 pkgs/by-name/pi/pihole-ftl/package.nix

diff --git a/pkgs/by-name/pi/pihole-ftl/0000-fix-readline-linking.patch b/pkgs/by-name/pi/pihole-ftl/0000-fix-readline-linking.patch
new file mode 100644
index 000000000000..9c5869537f6b
--- /dev/null
+++ b/pkgs/by-name/pi/pihole-ftl/0000-fix-readline-linking.patch
@@ -0,0 +1,35 @@
+--- a/src/CMakeLists.txt
++++ b/src/CMakeLists.txt
+@@ -208,12 +208,11 @@
+ 
+ find_library(LIBREADLINE NAMES libreadline${CMAKE_STATIC_LIBRARY_SUFFIX} readline)
+ find_library(LIBHISTORY NAMES libhistory${CMAKE_STATIC_LIBRARY_SUFFIX} history)
+-find_library(LIBTERMCAP NAMES libtermcap${CMAKE_STATIC_LIBRARY_SUFFIX} termcap)
+-if(LIBREADLINE AND LIBHISTORY AND LIBTERMCAP)
++if(LIBREADLINE AND LIBHISTORY)
+     message(STATUS "Building FTL with readline support: YES")
+     target_compile_definitions(FTL PRIVATE LUA_USE_READLINE)
+     target_compile_definitions(pihole-FTL PRIVATE LUA_USE_READLINE)
+-    target_link_libraries(pihole-FTL ${LIBREADLINE} ${LIBHISTORY} ${LIBTERMCAP})
++    target_link_libraries(pihole-FTL ${LIBREADLINE} ${LIBHISTORY})
+ else()
+     message(STATUS "Building FTL with readline support: NO")
+ endif()
+--- a/src/lua/CMakeLists.txt
++++ b/src/lua/CMakeLists.txt
+@@ -71,13 +71,13 @@
+ target_compile_definitions(lua PRIVATE LUA_USE_POSIX)
+ 
+ # Set the default path that Lua uses to look for Lua libraries.
+-target_compile_definitions(lua PRIVATE LUA_PATH_DEFAULT="/opt/pihole/libs/?.lua")
++target_compile_definitions(lua PRIVATE LUA_PATH_DEFAULT="/var/empty/pihole/libs/?.lua")
+ 
+ if(LUA_DL STREQUAL "true")
+     target_compile_definitions(lua PRIVATE LUA_USE_DLOPEN)
+ endif()
+ 
+-if(LIBREADLINE AND LIBHISTORY AND LIBTERMCAP)
++if(LIBREADLINE AND LIBHISTORY)
+     message(STATUS "Embedded LUA will use readline for history: YES")
+     target_compile_definitions(lua PRIVATE LUA_USE_READLINE)
+ else()
diff --git a/pkgs/by-name/pi/pihole-ftl/0001-remove-fortify-source.patch b/pkgs/by-name/pi/pihole-ftl/0001-remove-fortify-source.patch
new file mode 100644
index 000000000000..c129a6ec250f
--- /dev/null
+++ b/pkgs/by-name/pi/pihole-ftl/0001-remove-fortify-source.patch
@@ -0,0 +1,11 @@
+--- a/src/CMakeLists.txt
++++ b/src/CMakeLists.txt
+@@ -46,7 +46,7 @@ set(SQLITE_DEFINES "-DSQLITE_OMIT_LOAD_EXTENSION -DSQLITE_DEFAULT_MEMSTATUS=0 -D
+ # -Wl,-z,now: Disable lazy binding
+ # -Wl,-z,relro: Read-only segments after relocation
+ # -fno-common: Emit globals without explicit initializer from `.bss` to `.data`. This causes GCC to reject multiple definitions of global variables. This is the new default from GCC-10 on.
+-set(HARDENING_FLAGS "-fstack-protector-strong -Wp,-D_FORTIFY_SOURCE=2 -Wl,-z,relro,-z,now -fexceptions -funwind-tables -fasynchronous-unwind-tables -Wl,-z,defs -Wl,-z,now -Wl,-z,relro -fno-common")
++set(HARDENING_FLAGS "-fstack-protector-strong -Wl,-z,relro,-z,now -fexceptions -funwind-tables -fasynchronous-unwind-tables -Wl,-z,defs -Wl,-z,now -Wl,-z,relro -fno-common")
+ set(DEBUG_FLAGS "-rdynamic -fno-omit-frame-pointer")
+
+ # -Wall: This enables all the warnings about constructions that some users consider questionable, and that are easy to avoid (or modify to prevent the warning), even in conjunction with macros. This also enables some language-specific warnings described in C++ Dialect Options and Objective-C and Objective-C++ Dialect Options.
diff --git a/pkgs/by-name/pi/pihole-ftl/0002-fix-use-after-free.patch b/pkgs/by-name/pi/pihole-ftl/0002-fix-use-after-free.patch
new file mode 100644
index 000000000000..3b3ca6221d01
--- /dev/null
+++ b/pkgs/by-name/pi/pihole-ftl/0002-fix-use-after-free.patch
@@ -0,0 +1,17 @@
+diff --git a/src/syscalls/realloc.c b/src/syscalls/realloc.c
+index 9bdb3fa..9370421 100644
+--- a/src/syscalls/realloc.c
++++ b/src/syscalls/realloc.c
+@@ -39,11 +39,11 @@ void __attribute__((alloc_size(2))) *FTLrealloc(void *ptr_in, const size_t size,
+ 
+ 	// Handle other errors than EINTR
+ 	if(ptr_out == NULL)
+-		logg("FATAL: Memory reallocation (%p -> %zu) failed in %s() (%s:%i)",
+-		     ptr_in, size, func, file, line);
++		logg("FATAL: Memory reallocation (%zu) failed in %s() (%s:%i)",
++		     size, func, file, line);
+ 
+ 	// Restore errno value
+ 	errno = _errno;
+ 
+ 	return ptr_out;
diff --git a/pkgs/by-name/pi/pihole-ftl/package.nix b/pkgs/by-name/pi/pihole-ftl/package.nix
new file mode 100644
index 000000000000..8db8a4e55940
--- /dev/null
+++ b/pkgs/by-name/pi/pihole-ftl/package.nix
@@ -0,0 +1,69 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, gmp
+, libidn
+, nettle
+, readline
+, ncurses
+, xxd
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "pihole-ftl";
+  version = "5.25.1";
+
+  src = fetchFromGitHub {
+    owner = "pi-hole";
+    repo = "FTL";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-LG/btYXRUJ97CpOB4OCmzkd+FOSN5E6sXV+kLt63GG8=";
+  };
+
+  patches = [
+    ./0000-fix-readline-linking.patch
+    # Nix enables fortification, avoid duplicating the compile definition
+    ./0001-remove-fortify-source.patch
+    ./0002-fix-use-after-free.patch
+  ];
+
+  nativeBuildInputs = [ cmake xxd ];
+
+  buildInputs = [ gmp libidn nettle readline ncurses ];
+
+  postPatch = [
+    # Swap the static library suffix options to shared for non-static builds
+    (lib.optionalString (!stdenv.hostPlatform.isStatic) ''
+      substituteInPlace src/CMakeLists.txt \
+        --replace "CMAKE_STATIC_LIBRARY_SUFFIX" "CMAKE_SHARED_LIBRARY_SUFFIX"
+    '')
+
+    ''
+      substituteInPlace src/version.h.in \
+        --replace "@GIT_VERSION@" "v${finalAttrs.version}" \
+        --replace "@GIT_DATE@" "1970-01-01" \
+        --replace "@GIT_BRANCH@" "master" \
+        --replace "@GIT_TAG@" "v${finalAttrs.version}" \
+        --replace "@GIT_HASH@" "builtfromreleasetarball"
+    ''
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp pihole-FTL $out/bin
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Pi-hole FTL engine";
+    homepage = "https://github.com/pi-hole/FTL";
+    license = licenses.eupl12;
+    maintainers = with maintainers; [ williamvds ];
+    platforms = platforms.linux;
+    mainProgram = "pihole-FTL";
+  };
+})
