From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cpio: add some key reverse dependencies to passthru.tests
Date: Fri, 26 May 2023 05:41:48 +0000
Message-ID: <234143.patch.d6abff1574e9@nixpkgs.nixlore.dev>
In-Reply-To: <234143@nixpkgs.nixlore.dev>
References: <234143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234143/commits/d6abff1574e9ecf774aea35b539acb52c6998d22
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3349cfc4dfd02fbb58d3219da0b41f1d6c70721c)
---
 pkgs/tools/archivers/cpio/default.nix | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/archivers/cpio/default.nix b/pkgs/tools/archivers/cpio/default.nix
index da3a4a2114c9..0fe726f09977 100644
--- a/pkgs/tools/archivers/cpio/default.nix
+++ b/pkgs/tools/archivers/cpio/default.nix
@@ -1,4 +1,13 @@
-{ lib, stdenv, fetchurl }:
+{ lib
+, stdenv
+, fetchurl
+
+# for passthru.tests
+, git
+, libguestfs
+, nixosTests
+, rpm
+}:
 
 stdenv.mkDerivation rec {
   pname = "cpio";
@@ -17,6 +26,12 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
+  passthru.tests = {
+    inherit libguestfs rpm;
+    git = git.tests.withInstallCheck;
+    initrd = nixosTests.systemd-initrd-simple;
+  };
+
   meta = with lib; {
     homepage = "https://www.gnu.org/software/cpio/";
     description = "A program to create or extract from cpio archives";
