From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdfdiff: 0.92 -> 0.93
Date: Tue, 18 Oct 2022 03:28:44 +0000
Message-ID: <196519.patch.e2dfb801b60c@nixpkgs.nixlore.dev>
In-Reply-To: <196519@nixpkgs.nixlore.dev>
References: <196519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196519/commits/e2dfb801b60ce06c898dc983063603e8779e3f4d
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/pdfdiff/default.nix | 42 ++++++++++++----------
 1 file changed, 24 insertions(+), 18 deletions(-)

diff --git a/pkgs/applications/misc/pdfdiff/default.nix b/pkgs/applications/misc/pdfdiff/default.nix
index e21b06bf25ca..1db342260ab3 100644
--- a/pkgs/applications/misc/pdfdiff/default.nix
+++ b/pkgs/applications/misc/pdfdiff/default.nix
@@ -1,34 +1,40 @@
-{ lib, python2Packages, fetchurl, xpdf }:
+{ lib, stdenv, python3Packages, fetchFromGitHub, makeWrapper, xpdf, testers, pdfdiff }:
 
-python2Packages.buildPythonApplication rec {
+stdenv.mkDerivation rec {
   pname = "pdfdiff";
-  version = "0.92";
+  version = "0.93";
 
-  src = fetchurl {
-    url = "https://www.cs.ox.ac.uk/people/cas.cremers/downloads/software/pdfdiff.py";
-    sha256 = "0zxwjjbklz87wkbhkmsvhc7xmv5php7m2a9vm6ydhmhlxsybf836";
+  src = fetchFromGitHub {
+    owner = "cascremers";
+    repo = "pdfdiff";
+    rev = version;
+    sha256 = "sha256-NPki/PFm0b71Ksak1mimR4w6J2a0jBCbQDTMQR4uZFI=";
   };
 
-  buildInputs = [  python2Packages.wrapPython ];
+  postPatch = ''
+    sed -i -r 's|progName = "pdfdiff.py"|progName = "pdfdiff"|' pdfdiff.py
+  '';
+
+  nativeBuildInputs = [ makeWrapper ];
 
   dontConfigure = true;
   dontBuild = true;
   doCheck = false;
 
-  unpackPhase = "cp $src pdfdiff.py";
+  installPhase = ''
+    install -D -m 0755 pdfdiff.py $out/bin/pdfdiff
+  '';
 
-  postPatch = ''
-    sed -i -r 's|pdftotextProgram = "pdftotext"|pdftotextProgram = "${xpdf}/bin/pdftotext"|' pdfdiff.py
-    sed -i -r 's|progName = "pdfdiff.py"|progName = "pdfdiff"|' pdfdiff.py
-    '';
+  postFixup = ''
+    substituteInPlace $out/bin/pdfdiff --replace "#!/usr/bin/env python3" "#!${python3Packages.python.interpreter}"
 
-  installPhase = ''
-    mkdir -p $out/bin
-    cp pdfdiff.py $out/bin/pdfdiff
-    chmod +x $out/bin/pdfdiff
+    wrapProgram $out/bin/pdfdiff --prefix PATH : ${lib.makeBinPath [ xpdf ]}
+  '';
 
-    substituteInPlace $out/bin/pdfdiff --replace "#!/usr/bin/python" "#!${python2Packages.python.interpreter}"
-    '';
+  passthru.tests.version = testers.testVersion {
+    package = pdfdiff;
+    command = "pdfdiff --help";
+  };
 
   meta = with lib; {
     homepage = "http://www.cs.ox.ac.uk/people/cas.cremers/misc/pdfdiff.html";
