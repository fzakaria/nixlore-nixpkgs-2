From: "Tomas Morstein" <tomas.morstein@idea.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/17] yottadb: scratch multiversion support for now
Date: Mon, 04 Apr 2022 18:52:06 +0000
Message-ID: <167220.patch.955844cbf384@nixpkgs.nixlore.dev>
In-Reply-To: <167220@nixpkgs.nixlore.dev>
References: <167220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167220/commits/955844cbf38446c2a02094cf8208fd6ea2ae8d16
X-GitHub-Login: ztmr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/yottadb.nix                       | 10 ++++++----
 pkgs/by-name/yo/yottadb/build-from-source.nix |  6 ++----
 pkgs/by-name/yo/yottadb/package.nix           | 15 ++++++---------
 3 files changed, 14 insertions(+), 17 deletions(-)

diff --git a/nixos/tests/yottadb.nix b/nixos/tests/yottadb.nix
index d976d8216c9c..def5f9be1ad6 100644
--- a/nixos/tests/yottadb.nix
+++ b/nixos/tests/yottadb.nix
@@ -1,8 +1,10 @@
-import ./make-test-python.nix ({ pkgs, ... }:
+import ./make-test-python.nix ({ pkgs,
+
+  # TODO: test co-existence of multiple versions
+  yottadbPackage ? pkgs.yottadb, ... }:
+
   let
-    # TODO: test co-existence of multiple versions
-    ydbBase = pkgs.yottadb.latest;
-    ydbWithAsan = ydbBase.override { enableAsan = true; };
+    ydbWithAsan = yottadbPackage.override { enableAsan = true; };
     ydbTestRtn = pkgs.writeText "ydbTest.m" ''
       writeDb N I F I=0:1:100 S ^ydbTest(I)=$J
         ZHALT $G(^ydbTest($R(100)))'=$J
diff --git a/pkgs/by-name/yo/yottadb/build-from-source.nix b/pkgs/by-name/yo/yottadb/build-from-source.nix
index 12e72aef1079..d751db5ae388 100644
--- a/pkgs/by-name/yo/yottadb/build-from-source.nix
+++ b/pkgs/by-name/yo/yottadb/build-from-source.nix
@@ -1,6 +1,4 @@
-{ ydbVersion, ydbCommitRef, ydbNixHash,
-
-enableAsan ? false,
+{ ydbVersion, ydbCommitRef, ydbNixHash, enableAsan,
 
 lib, config, makeWrapper, stdenv, writeText, writeScript,
 
@@ -242,7 +240,7 @@ stdenv.mkDerivation rec {
     ln -rs $libYdbUtil-utf8.so $libYdbUtil.so
   '';
 
-  passthru.tests = nixosTests.yottadb;
+  passthru.tests = { inherit (nixosTests) yottadb; };
 
   meta = with lib; {
     description = "A proven Multi-Language NoSQL database engine";
diff --git a/pkgs/by-name/yo/yottadb/package.nix b/pkgs/by-name/yo/yottadb/package.nix
index 230cc1b60e39..653b3b162898 100644
--- a/pkgs/by-name/yo/yottadb/package.nix
+++ b/pkgs/by-name/yo/yottadb/package.nix
@@ -1,15 +1,12 @@
-{ callPackage }:
+{ callPackage, enableAsan ? false }:
 
 # NOTE: `ydbCommitRef` MUST be a commit, since it is used in `YDB_RELEASE_STAMP`
 # This is why we are fetching the source by the commit hash and not simply by the version tag.
+callPackage ./build-from-source.nix {
+  inherit enableAsan;
 
-rec {
-  latest = r202;
-
-  r202 = callPackage ./build-from-source.nix {
-    ydbVersion = "2.02";
-    ydbCommitRef = "6b6853170ca3b3bf71176d2802573d4410d83dad"; # r2.02 tag
-    ydbNixHash = "sha256-CpwzEhkusyA5veiKzMdA7fZVDnpHKAeXR1ukcfVVazg=";
-  };
+  ydbVersion = "2.02";
+  ydbCommitRef = "6b6853170ca3b3bf71176d2802573d4410d83dad"; # r2.02 tag
+  ydbNixHash = "sha256-CpwzEhkusyA5veiKzMdA7fZVDnpHKAeXR1ukcfVVazg=";
 }
 
