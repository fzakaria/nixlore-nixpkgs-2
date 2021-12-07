From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zydis: add patch for CVE-2021-41253
Date: Tue, 07 Dec 2021 18:46:35 +0000
Message-ID: <149426.patch.f7fc10f37115@nixpkgs.nixlore.dev>
In-Reply-To: <149426@nixpkgs.nixlore.dev>
References: <149426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149426/commits/f7fc10f37115878740509518c789cffd37603164
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/zydis/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/zydis/default.nix b/pkgs/development/libraries/zydis/default.nix
index dd3f4b916314..e59c517c8c99 100644
--- a/pkgs/development/libraries/zydis/default.nix
+++ b/pkgs/development/libraries/zydis/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, cmake }:
+{ lib, stdenv, fetchFromGitHub, fetchpatch, cmake }:
 
 stdenv.mkDerivation rec {
   pname = "zydis";
@@ -12,6 +12,14 @@ stdenv.mkDerivation rec {
     fetchSubmodules = true;
   };
 
+  patches = [
+    (fetchpatch {
+      name = "CVE-2021-41253.patch";
+      url = "https://github.com/zyantific/zydis/commit/330b259583ade789886ce11af2ebcd030097dcbf.patch";
+      sha256 = "137lvqcm5fabv82f11c28skczb0hrmqh7i9a7hj2121p0nd729rr";
+    })
+  ];
+
   nativeBuildInputs = [ cmake ];
 
   meta = with lib; {
