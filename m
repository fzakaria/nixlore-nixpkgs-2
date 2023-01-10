From: "Piper McCorkle" <contact@piperswe.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] recoll: add python package dependencies
Date: Tue, 10 Jan 2023 19:08:08 +0000
Message-ID: <210080.patch.b49ae60a8e0a@nixpkgs.nixlore.dev>
In-Reply-To: <210080@nixpkgs.nixlore.dev>
References: <210080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210080/commits/b49ae60a8e0a40150f9cbe34c61ed8573232a6dc
X-GitHub-Login: piperswe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/search/recoll/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/search/recoll/default.nix b/pkgs/applications/search/recoll/default.nix
index 5656c342b5a9..837de2c308d9 100644
--- a/pkgs/applications/search/recoll/default.nix
+++ b/pkgs/applications/search/recoll/default.nix
@@ -24,6 +24,7 @@
 , perlPackages
 , pkg-config
 , poppler_utils
+, python3
 , python3Packages
 , qtbase
 , unrtf
@@ -60,7 +61,7 @@ mkDerivation rec {
   ];
 
   buildInputs = [
-    bison chmlib python3Packages.python xapian zlib
+    bison chmlib (python3.withPackages (p: with p; [ mutagen pylzma icalendar rarfile pychm ])) xapian zlib
   ] ++ lib.optional withGui qtbase
     ++ lib.optional stdenv.isDarwin libiconv;
 
