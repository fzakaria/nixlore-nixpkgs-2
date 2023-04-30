From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 019/100] ldb: fix cross & add libxcrypt
Date: Sun, 30 Apr 2023 08:41:47 +0000
Message-ID: <229082.patch.7840aefcdb0c@nixpkgs.nixlore.dev>
In-Reply-To: <229082@nixpkgs.nixlore.dev>
References: <229082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229082/commits/7840aefcdb0c599936af0803732737d78e37415c
X-GitHub-Login: StillerHarpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ERROR: Python module pytdb of version 1.4.7 not found, and bundling disabled
(cherry picked from commit 0d4a49af8670cf2adf2e23a65830ca4e0bdbe4b2)
---
 pkgs/development/libraries/ldb/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/ldb/default.nix b/pkgs/development/libraries/ldb/default.nix
index 37856f5a0130..bdd630103e37 100644
--- a/pkgs/development/libraries/ldb/default.nix
+++ b/pkgs/development/libraries/ldb/default.nix
@@ -12,6 +12,7 @@
 , docbook_xml_dtd_42
 , cmocka
 , wafHook
+, libxcrypt
 }:
 
 stdenv.mkDerivation rec {
@@ -32,6 +33,8 @@ stdenv.mkDerivation rec {
     libxslt
     docbook-xsl-nons
     docbook_xml_dtd_42
+    tdb
+    tevent
   ];
 
   buildInputs = [
@@ -42,6 +45,7 @@ stdenv.mkDerivation rec {
     tevent
     popt
     cmocka
+    libxcrypt
   ];
 
   # otherwise the configure script fails with
