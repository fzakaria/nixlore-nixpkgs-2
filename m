From: "Et7f3" <cadeaudeelie@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ponyc: fix test on darwin
Date: Tue, 31 Jan 2023 04:18:11 +0000
Message-ID: <213714.patch.b5c4ce7ee623@nixpkgs.nixlore.dev>
In-Reply-To: <213714@nixpkgs.nixlore.dev>
References: <213714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213714/commits/b5c4ce7ee6232c2c33920d2ffbb6fa2faa3ce8c8
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ponyc/default.nix     |  3 +--
 .../compilers/ponyc/disable-tests.patch          | 16 ----------------
 2 files changed, 1 insertion(+), 18 deletions(-)
 delete mode 100644 pkgs/development/compilers/ponyc/disable-tests.patch

diff --git a/pkgs/development/compilers/ponyc/default.nix b/pkgs/development/compilers/ponyc/default.nix
index fbb457359149..a1d99c3f4db0 100644
--- a/pkgs/development/compilers/ponyc/default.nix
+++ b/pkgs/development/compilers/ponyc/default.nix
@@ -24,9 +24,8 @@ stdenv.mkDerivation (rec {
   nativeBuildInputs = [ cmake makeWrapper which python3 ];
   buildInputs = [ libxml2 z3 ];
 
-  # Sandbox disallows network access, so disabling problematic networking tests
+  __darwinAllowLocalNetworking = true;
   patches = [
-    ./disable-tests.patch
     (substituteAll {
       src = ./make-safe-for-sandbox.patch;
       googletest = fetchFromGitHub {
diff --git a/pkgs/development/compilers/ponyc/disable-tests.patch b/pkgs/development/compilers/ponyc/disable-tests.patch
deleted file mode 100644
index b3d83483a5f8..000000000000
--- a/pkgs/development/compilers/ponyc/disable-tests.patch
+++ /dev/null
@@ -1,16 +0,0 @@
-diff --git a/packages/net/_test.pony b/packages/net/_test.pony
-index 9044dfb1..f0ea10f7 100644
---- a/packages/net/_test.pony
-+++ b/packages/net/_test.pony
-@@ -26,11 +26,6 @@ actor \nodoc\ Main is TestList
-       test(_TestTCPThrottle)
-     end
- 
--    // Tests below exclude osx and are listed alphabetically
--    ifdef not osx then
--      test(_TestBroadcast)
--    end
--
- class \nodoc\ _TestPing is UDPNotify
-   let _h: TestHelper
-   let _ip: NetAddress
