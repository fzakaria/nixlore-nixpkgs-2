From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/3]_ocamlPackages.notty:_0.2.2_=E2=86=92_0.2.3?=
Date: Fri, 02 Sep 2022 19:39:06 +0000
Message-ID: <189500.patch.bc76141e4e1b@nixpkgs.nixlore.dev>
In-Reply-To: <189500@nixpkgs.nixlore.dev>
References: <189500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189500/commits/bc76141e4e1b9290bd250800dabd5af38a546fd4
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/notty/default.nix           | 39 ++++++-------------
 1 file changed, 12 insertions(+), 27 deletions(-)

diff --git a/pkgs/development/ocaml-modules/notty/default.nix b/pkgs/development/ocaml-modules/notty/default.nix
index 0e9de5807ff3..9bab0482668e 100644
--- a/pkgs/development/ocaml-modules/notty/default.nix
+++ b/pkgs/development/ocaml-modules/notty/default.nix
@@ -1,40 +1,25 @@
-{ stdenv, lib, fetchurl, ocaml, findlib, ocamlbuild, topkg, ocb-stubblr
-, result, uucp, uuseg, uutf
-, lwt     ? null }:
+{ lib, buildDunePackage, fetchurl, cppo
+, uutf
+, lwt
+}:
 
-with lib;
+buildDunePackage rec {
+  version = "0.2.3";
+  pname = "notty";
 
-if versionOlder ocaml.version "4.05"
-|| versionAtLeast ocaml.version "4.14"
-then throw "notty is not available for OCaml ${ocaml.version}"
-else
-
-let withLwt = lwt != null; in
-
-stdenv.mkDerivation rec {
-  version = "0.2.2";
-  pname = "ocaml${ocaml.version}-notty";
+  minimalOCamlVersion = "4.08";
 
   src = fetchurl {
     url = "https://github.com/pqwy/notty/releases/download/v${version}/notty-${version}.tbz";
-    sha256 = "1y3hx8zjri3x50nyiqal5gak1sw54gw3xssrqbj7srinvkdmrz1q";
+    sha256 = "sha256-dGWfsUBz20Q4mJiRqyTyS++Bqkl9rBbZpn+aHJwgCCQ=";
   };
 
-  nativeBuildInputs = [ ocaml findlib ocamlbuild ];
-  buildInputs = [ ocb-stubblr topkg ocamlbuild ];
-  propagatedBuildInputs = [ result uucp uuseg uutf ] ++
-                          optional withLwt lwt;
-
-  strictDeps = true;
-
-  buildPhase = topkg.buildPhase
-  + " --with-lwt ${boolToString withLwt}";
+  nativeBuildInputs = [ cppo ];
 
-  inherit (topkg) installPhase;
+  propagatedBuildInputs = [ lwt uutf ];
 
-  meta = {
+  meta = with lib; {
     homepage = "https://github.com/pqwy/notty";
-    inherit (ocaml.meta) platforms;
     description = "Declarative terminal graphics for OCaml";
     license = licenses.isc;
     maintainers = with maintainers; [ sternenseemann ];
