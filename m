From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghostscript: add patch for CVE-2023-38559
Date: Sat, 09 Sep 2023 14:48:26 +0000
Message-ID: <254253.patch.73db23fd5ae1@nixpkgs.nixlore.dev>
In-Reply-To: <254253@nixpkgs.nixlore.dev>
References: <254253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254253/commits/73db23fd5ae113cf3472d78cc364d0d1cd19f2b7
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/ghostscript/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/misc/ghostscript/default.nix b/pkgs/misc/ghostscript/default.nix
index 95e212c32365..40dcec7d84aa 100644
--- a/pkgs/misc/ghostscript/default.nix
+++ b/pkgs/misc/ghostscript/default.nix
@@ -2,6 +2,7 @@
 , stdenv
 , lib
 , fetchurl
+, fetchpatch
 , pkg-config
 , zlib
 , expat
@@ -71,6 +72,11 @@ stdenv.mkDerivation rec {
   patches = [
     ./urw-font-files.patch
     ./doc-no-ref.diff
+    (fetchpatch {
+      name = "CVE-2023-38559.patch";
+      url = "https://git.ghostscript.com/?p=ghostpdl.git;a=patch;h=d81b82c70bc1fb9991bb95f1201abb5dea55f57f";
+      hash = "sha512-58meVzUl0JHR0tDGJHCzJYjEs17MakzYEnzCt3ALscalO0rCA6ymheyRz0+Dt6VOlS67lrd3vTatDxqhsP068Q==";
+    })
   ];
 
   outputs = [ "out" "man" "doc" ];
