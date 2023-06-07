From: "Morgan Wolfe" <corp@m0rg.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bootil: patch for aarch64 support
Date: Wed, 07 Jun 2023 19:53:18 +0000
Message-ID: <236507.patch.048dc8937112@nixpkgs.nixlore.dev>
In-Reply-To: <236507@nixpkgs.nixlore.dev>
References: <236507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236507/commits/048dc89371126d25b973ce3ac96a968c4b4c8fd8
X-GitHub-Login: m0rg-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package has been disabled on aarch64-linux since #51813 in 2018, but was
not updated to include aarch64-darwin in badPlatforms, so it's been failing
there. While investigating the build failure, I found that it would be trivial
to patch bootil to compile on aarch64.

The only x86-specific code in bootil is in src/3rdParty/smhasher/Platform.h,
which defines a function which references the x86 RDTSC instruction using
inline assembly. That function is neither exported nor used by the library
itself, so I've patched it out and re-enabled aarch64 compilation.
---
 .../libraries/bootil/0001-no-rdtsc.patch      | 29 +++++++++++++++++++
 pkgs/development/libraries/bootil/default.nix |  3 +-
 2 files changed, 31 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/libraries/bootil/0001-no-rdtsc.patch

diff --git a/pkgs/development/libraries/bootil/0001-no-rdtsc.patch b/pkgs/development/libraries/bootil/0001-no-rdtsc.patch
new file mode 100644
index 000000000000..e2f2c2596769
--- /dev/null
+++ b/pkgs/development/libraries/bootil/0001-no-rdtsc.patch
@@ -0,0 +1,29 @@
+diff --git a/src/3rdParty/smhasher/Platform.h b/src/3rdParty/smhasher/Platform.h
+index 538835f..0faf539 100644
+--- a/src/3rdParty/smhasher/Platform.h
++++ b/src/3rdParty/smhasher/Platform.h
+@@ -29,10 +29,6 @@ void SetAffinity ( int cpu );
+ 
+ #define BIG_CONSTANT(x) (x)
+ 
+-// RDTSC == Read Time Stamp Counter
+-
+-#define rdtsc() __rdtsc()
+-
+ //-----------------------------------------------------------------------------
+ // Other compilers
+ 
+@@ -70,13 +66,6 @@ inline uint64_t rotr64 ( uint64_t x, int8_t r )
+ 
+ #define BIG_CONSTANT(x) (x##LLU)
+ 
+-__inline__ unsigned long long int rdtsc()
+-{
+-    unsigned long long int x;
+-    __asm__ volatile ("rdtsc" : "=A" (x));
+-    return x;
+-}
+-
+ #include <strings.h>
+ #define _stricmp strcasecmp
+ 
diff --git a/pkgs/development/libraries/bootil/default.nix b/pkgs/development/libraries/bootil/default.nix
index dab559afdace..f39512f3a747 100644
--- a/pkgs/development/libraries/bootil/default.nix
+++ b/pkgs/development/libraries/bootil/default.nix
@@ -15,6 +15,8 @@ stdenv.mkDerivation {
     sha256 = "1njdj6nvmwf7j2fwqbyvd1cf5l52797vk2wnsliylqdzqcjmfpij";
   };
 
+  patches = [ ./0001-no-rdtsc.patch ];
+
   # Avoid guessing where files end up. Just use current directory.
   postPatch = ''
     substituteInPlace projects/premake4.lua \
@@ -40,6 +42,5 @@ stdenv.mkDerivation {
     maintainers = with maintainers; [ abigailbuccaneer ];
     # Build uses `-msse` and `-mfpmath=sse`
     platforms = platforms.all;
-    badPlatforms = [ "aarch64-linux" ];
   };
 }
