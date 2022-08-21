From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rubber: 1.5.1 -> 1.6.0
Date: Sun, 21 Aug 2022 12:50:00 +0000
Message-ID: <187738.patch.75b3fefb8b5f@nixpkgs.nixlore.dev>
In-Reply-To: <187738@nixpkgs.nixlore.dev>
References: <187738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187738/commits/75b3fefb8b5fb874efd5babbcb5dc902318917ed
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/rubber/default.nix | 29 ++++++++++++++++-------
 1 file changed, 20 insertions(+), 9 deletions(-)

diff --git a/pkgs/tools/typesetting/rubber/default.nix b/pkgs/tools/typesetting/rubber/default.nix
index c09ae04e3a1d..9d9393b3c259 100644
--- a/pkgs/tools/typesetting/rubber/default.nix
+++ b/pkgs/tools/typesetting/rubber/default.nix
@@ -1,27 +1,38 @@
-{ fetchurl, lib, stdenv, python3Packages, texinfo }:
+{ lib, stdenv, fetchFromGitLab, python3Packages, texinfo }:
 
 python3Packages.buildPythonApplication rec {
   pname = "rubber";
-  version = "1.5.1";
+  version = "1.6.0";
 
-  src = fetchurl {
-    url = "https://launchpad.net/rubber/trunk/${version}/+download/${pname}-${version}.tar.gz";
-    sha256 = "178dmrp0mza5gqjiqgk6dqs0c10s0c517pk6k9pjbam86vf47a1p";
+  src = fetchFromGitLab {
+    owner = "latex-rubber";
+    repo = "rubber";
+    rev = "${version}";
+    hash = "sha256-7sv9N3PES5N41yYyXNWfaZ6IhLW6SqMiCHdamsSPQzg=";
   };
 
   # I'm sure there is a better way to pass these parameters to the build script...
   postPatch = ''
     substituteInPlace setup.py \
-      --replace 'pdf  = True' 'pdf = False' \
-      --replace '$base/man'   'share/man' \
+      --replace 'pdf = True' 'pdf = False' \
       --replace '$base/info'  'share/info' \
+      --replace '$base/man'   'share/man' \
       --replace '$base/share' 'share'
+
+    substituteInPlace tests/run.sh \
+      --replace /var/tmp /tmp
   '';
 
   nativeBuildInputs = [ texinfo ];
 
   checkPhase = ''
-    cd tests && ${stdenv.shell} run.sh
+    runHook preCheck
+
+    pushd tests >/dev/null
+    ${stdenv.shell} run.sh
+    popd >/dev/null
+
+    runHook postCheck
   '';
 
   meta = with lib; {
@@ -36,7 +47,7 @@ python3Packages.buildPythonApplication rec {
       of pdfLaTeX to produce PDF documents.
     '';
     license = licenses.gpl2Plus;
-    homepage = "https://launchpad.net/rubber";
+    homepage = "https://gitlab.com/latex-rubber/rubber";
     maintainers = with maintainers; [ ttuegel peterhoeg ];
     platforms = platforms.unix;
   };
