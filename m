From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] goffice: Support lasem 0.7
Date: Mon, 07 Nov 2022 19:05:03 +0000
Message-ID: <200071.patch.b4d3737635ac@nixpkgs.nixlore.dev>
In-Reply-To: <200071@nixpkgs.nixlore.dev>
References: <200071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200071/commits/b4d3737635acc924be3a2c10cd22cc653084fb92
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/goffice/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/libraries/goffice/default.nix b/pkgs/development/libraries/goffice/default.nix
index 883f59b7dd2e..a2e42fcb4d3e 100644
--- a/pkgs/development/libraries/goffice/default.nix
+++ b/pkgs/development/libraries/goffice/default.nix
@@ -1,6 +1,7 @@
 { stdenv
 , lib
 , fetchurl
+, fetchpatch
 , pkg-config
 , intltool
 , autoreconfHook
@@ -30,6 +31,15 @@ stdenv.mkDerivation rec {
     sha256 = "J/1YeW+qHNTMASDDTqhTFaCJHscfVbxnk8FOzxaKP1c=";
   };
 
+  patches = [
+    # Support lasem 0.7.
+    # https://gitlab.gnome.org/GNOME/goffice/-/merge_requests/7
+    (fetchpatch {
+      url = "https://gitlab.gnome.org/GNOME/goffice/-/commit/5ebb6be7ded738c7f7a0ab32e8cf30c5115dcd51.patch";
+      sha256 = "iYQSqsuR+NpXj1T7u6lSlXhHBI3h5OOvVTLDAjNHwhU=";
+    })
+  ];
+
   nativeBuildInputs = [
     pkg-config
     intltool
@@ -56,6 +66,7 @@ stdenv.mkDerivation rec {
 
   configureFlags = [
     "--enable-gtk-doc"
+    "--with-lasem"
   ];
 
   enableParallelBuilding = true;
