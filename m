From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.cairo2: refactor
Date: Thu, 10 Jun 2021 01:15:12 +0000
Message-ID: <126431.patch.de86e3ca1ea3@nixpkgs.nixlore.dev>
In-Reply-To: <126431@nixpkgs.nixlore.dev>
References: <126431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126431/commits/de86e3ca1ea346b96e8fd9811d1578c339e76dd3
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/cairo2/default.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/ocaml-modules/cairo2/default.nix b/pkgs/development/ocaml-modules/cairo2/default.nix
index 0a9922f67885..bfea100a5bab 100644
--- a/pkgs/development/ocaml-modules/cairo2/default.nix
+++ b/pkgs/development/ocaml-modules/cairo2/default.nix
@@ -6,21 +6,25 @@ buildDunePackage rec {
 
   src = fetchurl {
     url = "https://github.com/Chris00/ocaml-cairo/releases/download/${version}/cairo2-${version}.tbz";
-    sha256 = "sha256-a7P1kiVmIwT6Fhtwxs29ffgO4iexsulxUoc9cnJmEK4=";
+    sha256 = "1bhhcrr74gc7a9qykcmi4zi0xy3xpp6wcw0v2vx088v64n9gbcvb";
   };
 
-  minimalOCamlVersion = "4.02";
   useDune2 = true;
 
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ cairo dune-configurator ];
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    cairo
+    dune-configurator
+  ];
 
   doCheck = !(stdenv.isDarwin
   # https://github.com/Chris00/ocaml-cairo/issues/19
   || lib.versionAtLeast ocaml.version "4.10");
 
   meta = with lib; {
-    homepage = "https://github.com/Chris00/ocaml-cairo";
     description = "Binding to Cairo, a 2D Vector Graphics Library";
     longDescription = ''
       This is a binding to Cairo, a 2D graphics library with support for
@@ -28,6 +32,7 @@ buildDunePackage rec {
       the X Window System, Quartz, Win32, image buffers, PostScript, PDF,
       and SVG file output.
     '';
+    homepage = "https://github.com/Chris00/ocaml-cairo";
     license = licenses.lgpl3;
     maintainers = with maintainers; [ jirkamarsik vbgl ];
   };
