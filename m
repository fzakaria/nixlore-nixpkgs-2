From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvm_11: patch to recognize Genode platform triples
Date: Sat, 13 Feb 2021 10:43:20 +0000
Message-ID: <112990.patch.deed9b9f3c9e@nixpkgs.nixlore.dev>
In-Reply-To: <112990@nixpkgs.nixlore.dev>
References: <112990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112990/commits/deed9b9f3c9e2d02a789c581d881ddc0c9fd821c
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch does not add Genode support to the Clang frontend or
LLVM runtime libraries, only the LLVM code generator.
---
 .../compilers/llvm/11/llvm-genode.patch       | 58 +++++++++++++++++++
 pkgs/development/compilers/llvm/11/llvm.nix   | 12 ++++
 2 files changed, 70 insertions(+)
 create mode 100644 pkgs/development/compilers/llvm/11/llvm-genode.patch

diff --git a/pkgs/development/compilers/llvm/11/llvm-genode.patch b/pkgs/development/compilers/llvm/11/llvm-genode.patch
new file mode 100644
index 000000000000..89278c7810d4
--- /dev/null
+++ b/pkgs/development/compilers/llvm/11/llvm-genode.patch
@@ -0,0 +1,58 @@
+diff --git a/include/llvm/ADT/Triple.h b/include/llvm/ADT/Triple.h
+index 6bad18f19244..95459ca997c5 100644
+--- a/include/llvm/ADT/Triple.h
++++ b/include/llvm/ADT/Triple.h
+@@ -166,6 +166,7 @@ public:
+     DragonFly,
+     FreeBSD,
+     Fuchsia,
++    Genode,
+     IOS,
+     KFreeBSD,
+     Linux,
+@@ -502,6 +503,8 @@ public:
+ 
+   bool isOSDragonFly() const { return getOS() == Triple::DragonFly; }
+ 
++  bool isOSGenode() const { return getOS() == Triple::Genode; }
++
+   bool isOSSolaris() const {
+     return getOS() == Triple::Solaris;
+   }
+diff --git a/lib/Support/Triple.cpp b/lib/Support/Triple.cpp
+index fec1985ccaca..1f3e4f07fb8e 100644
+--- a/lib/Support/Triple.cpp
++++ b/lib/Support/Triple.cpp
+@@ -197,6 +197,7 @@ StringRef Triple::getOSTypeName(OSType Kind) {
+   case Emscripten: return "emscripten";
+   case FreeBSD: return "freebsd";
+   case Fuchsia: return "fuchsia";
++  case Genode: return "genode";
+   case Haiku: return "haiku";
+   case HermitCore: return "hermit";
+   case Hurd: return "hurd";
+@@ -494,6 +495,7 @@ static Triple::OSType parseOS(StringRef OSName) {
+     .StartsWith("dragonfly", Triple::DragonFly)
+     .StartsWith("freebsd", Triple::FreeBSD)
+     .StartsWith("fuchsia", Triple::Fuchsia)
++    .StartsWith("genode", Triple::Genode)
+     .StartsWith("ios", Triple::IOS)
+     .StartsWith("kfreebsd", Triple::KFreeBSD)
+     .StartsWith("linux", Triple::Linux)
+diff --git a/unittests/ADT/TripleTest.cpp b/unittests/ADT/TripleTest.cpp
+index dc7a28c72f20..eb62772c1dda 100644
+--- a/unittests/ADT/TripleTest.cpp
++++ b/unittests/ADT/TripleTest.cpp
+@@ -248,6 +248,12 @@ TEST(TripleTest, ParsedIDs) {
+   EXPECT_EQ(Triple::Fuchsia, T.getOS());
+   EXPECT_EQ(Triple::UnknownEnvironment, T.getEnvironment());
+ 
++  T = Triple("x86_64-unknown-genode");
++  EXPECT_EQ(Triple::x86_64, T.getArch());
++  EXPECT_EQ(Triple::UnknownVendor, T.getVendor());
++  EXPECT_EQ(Triple::Genode, T.getOS());
++  EXPECT_EQ(Triple::UnknownEnvironment, T.getEnvironment());
++
+   T = Triple("x86_64-unknown-hermit");
+   EXPECT_EQ(Triple::x86_64, T.getArch());
+   EXPECT_EQ(Triple::UnknownVendor, T.getVendor());
diff --git a/pkgs/development/compilers/llvm/11/llvm.nix b/pkgs/development/compilers/llvm/11/llvm.nix
index 868da1a5b207..c4f4c17be94e 100644
--- a/pkgs/development/compilers/llvm/11/llvm.nix
+++ b/pkgs/development/compilers/llvm/11/llvm.nix
@@ -35,6 +35,18 @@ in stdenv.mkDerivation (rec {
   src = fetch pname "0a5mb65xa5bal8q6cb37xgkqis2bip87fsafgq3wbsva9cjprn6c";
   polly_src = fetch "polly" "1smrqm9s0r2g9h0v0nil6y9wn2ih4l5bddk4dhgn538ngc7cxpq8";
 
+  patches = [
+    # Patch to recognize Genode system triples.
+    # This can be combined with a patched Clang and
+    # the GCC runtime libraries to build a Genode
+    # toolchain.
+    # The plan is to upstream once Clang can build for
+    # Genode using the LLVM runtime libraries, probably
+    # for release 13.
+    # https://github.com/tworaz/llvm-project/tree/genode
+    ./llvm-genode.patch
+  ];
+
   unpackPhase = ''
     unpackFile $src
     mv llvm-${release_version}* llvm
