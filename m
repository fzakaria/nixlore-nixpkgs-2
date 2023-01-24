From: "Et7f3" <cadeaudeelie@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocamlPackages.gd4o: fix build on darwin and probably on linux
Date: Tue, 24 Jan 2023 22:51:45 +0000
Message-ID: <212502.patch.a5ffa7993224@nixpkgs.nixlore.dev>
In-Reply-To: <212502@nixpkgs.nixlore.dev>
References: <212502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212502/commits/a5ffa79932244d21f7f7445b0ce35c2f0d37c5e8
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/gd4o/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/ocaml-modules/gd4o/default.nix b/pkgs/development/ocaml-modules/gd4o/default.nix
index 19a1b42f06bd..9923edc2e8db 100644
--- a/pkgs/development/ocaml-modules/gd4o/default.nix
+++ b/pkgs/development/ocaml-modules/gd4o/default.nix
@@ -12,6 +12,9 @@ stdenv.mkDerivation rec {
   buildInputs = [ ocaml findlib libjpeg libpng ];
   propagatedBuildInputs = [ gd zlib freetype ];
 
+  prePatch = ''
+    substituteInPlace Makefile --replace gcc cc
+  '';
 
   preInstall = ''
     mkdir -p $OCAMLFIND_DESTDIR/stublibs
