From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sigil: add patches for CVE-2019-14452
Date: Thu, 20 Aug 2020 20:31:30 +0000
Message-ID: <95873.patch.bc2597683303@nixpkgs.nixlore.dev>
In-Reply-To: <95873@nixpkgs.nixlore.dev>
References: <95873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95873/commits/bc25976833030809a093f775cecaa32dc3732dba
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/sigil/default.nix | 20 +++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/sigil/default.nix b/pkgs/applications/editors/sigil/default.nix
index ac171f60ead7..7da63aa694f3 100644
--- a/pkgs/applications/editors/sigil/default.nix
+++ b/pkgs/applications/editors/sigil/default.nix
@@ -1,5 +1,5 @@
 { stdenv, mkDerivation, fetchFromGitHub, cmake, pkgconfig, makeWrapper
-, boost, xercesc
+, boost, xercesc, fetchpatch
 , qtbase, qttools, qtwebkit, qtxmlpatterns
 , python3, python3Packages
 }:
@@ -15,6 +15,24 @@ mkDerivation rec {
     owner = "Sigil-Ebook";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "CVE-2019-14452.part-1.patch";
+      url = "https://github.com/Sigil-Ebook/Sigil/commit/369eebe936e4a8c83cc54662a3412ce8bef189e4.patch";
+      sha256 = "07pgy89lsp7332zgdraji4xbiy0yri00nfdd311nxi2scmf55izv";
+    })
+    (fetchpatch {
+      name = "CVE-2019-14452.part-2.patch";
+      url = "https://github.com/Sigil-Ebook/Sigil/commit/0979ba8d10c96ebca330715bfd4494ea0e019a8f.patch";
+      sha256 = "1fsqcgh6y3137fw5989gxv5wryvklcfdcqyk4pgi0nq7m6ydbj30";
+    })
+    (fetchpatch {
+      name = "CVE-2019-14452.part-3.patch";
+      url = "https://github.com/Sigil-Ebook/Sigil/commit/04e2f280cc4a0766bedcc7b9eb56449ceecc2ad4.patch";
+      sha256 = "1mza8kj9gyp25m0in4fdzad2w5cm2wy18ds0308qdx24bdlmr4j5";
+    })
+  ];
+
   pythonPath = with python3Packages; [ lxml ];
 
   nativeBuildInputs = [ cmake pkgconfig makeWrapper ];
