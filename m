From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] id3lib: add libiconv on Darwin
Date: Wed, 15 Sep 2021 01:54:48 +0000
Message-ID: <137942.patch.55b13ba09288@nixpkgs.nixlore.dev>
In-Reply-To: <137942@nixpkgs.nixlore.dev>
References: <137942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137942/commits/55b13ba09288881d569e81af03ba8fdc0dc97d10
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/id3lib/default.nix | 9 +++++++--
 pkgs/top-level/all-packages.nix               | 4 +++-
 2 files changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/id3lib/default.nix b/pkgs/development/libraries/id3lib/default.nix
index 141be2092a50..34ce21d7cbb9 100644
--- a/pkgs/development/libraries/id3lib/default.nix
+++ b/pkgs/development/libraries/id3lib/default.nix
@@ -1,4 +1,9 @@
-{lib, stdenv, fetchurl, zlib}:
+{ lib
+, stdenv
+, fetchurl
+, zlib
+, libiconv
+}:
 
 stdenv.mkDerivation rec {
   pname = "id3lib";
@@ -9,7 +14,7 @@ stdenv.mkDerivation rec {
     ./patch_id3lib_3.8.3_UTF16_writing_bug.diff
   ];
 
-  buildInputs = [ zlib ];
+  buildInputs = [ zlib ] ++ lib.optional stdenv.isDarwin libiconv;
 
   src = fetchurl {
     url = "mirror://sourceforge/id3lib/${pname}-${version}.tar.gz";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 424046b942b7..31358ac2e878 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16326,7 +16326,9 @@ with pkgs;
 
   icu = icu69;
 
-  id3lib = callPackage ../development/libraries/id3lib { };
+  id3lib = callPackage ../development/libraries/id3lib {
+    inherit (darwin) libiconv;
+  };
 
   idasen = with python3Packages; toPythonApplication idasen;
 
