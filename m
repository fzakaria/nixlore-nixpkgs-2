From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] recoll: replace antiword with abiword
Date: Wed, 07 Jun 2023 20:07:46 +0000
Message-ID: <236512.patch.1bc877572717@nixpkgs.nixlore.dev>
In-Reply-To: <236512@nixpkgs.nixlore.dev>
References: <236512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236512/commits/1bc877572717dbcd9c114b3f90590862de3fb86b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This cherry-picks a submitted-but-unmerged upstream patch to use
abiword instead of antiword.

Antiword does not understand the majority of MSWORD files, which are
"quick-saved".  Abiword does.
---
 pkgs/applications/search/recoll/default.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/search/recoll/default.nix b/pkgs/applications/search/recoll/default.nix
index 600900bb5d30..1d8200ce677d 100644
--- a/pkgs/applications/search/recoll/default.nix
+++ b/pkgs/applications/search/recoll/default.nix
@@ -1,8 +1,9 @@
 { stdenv
 , fetchurl
+, fetchpatch
 , lib
 , mkDerivation
-, antiword
+, abiword
 , bison
 , catdoc
 , chmlib
@@ -39,8 +40,8 @@ let filters = {
       # "binary-name = package" where:
       #  - "${package}/bin/${binary-name}" is the full path to the binary
       #  - occurrences of `"${binary-name}"` in recoll's filters should be fixed up
+      abiword = abiword;
       awk = gawk;
-      antiword = antiword;
       catppt = catdoc;
       djvused = djvulibre;
       djvutxt = djvulibre;
@@ -90,6 +91,14 @@ mkDerivation rec {
   patches = [
     # fix "No/bad main configuration file" error
     ./fix-datadir.patch
+
+    # use abiword instead of antiword; allows indexing "fast-saved"
+    # MSWORD files (which is most of them) instead of failing with
+    # "Word2: fast saved documents are not supported yet"
+    (fetchpatch {
+      url = "https://trac.xapian.org/raw-attachment/ticket/383/abiword.patch";
+      hash = "sha256-AOTM36cQhvCnuANjYTfQIT5wmq96BHKQrag+/7J9NYs=";
+    })
   ];
 
   nativeBuildInputs = [
