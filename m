From: "Dominik Schrempf" <dominik.schrempf@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] puddletag: 2.0.1 -> 2.1.1
Date: Tue, 08 Mar 2022 14:19:13 +0000
Message-ID: <163331.patch.151a0d0c7a50@nixpkgs.nixlore.dev>
In-Reply-To: <163331@nixpkgs.nixlore.dev>
References: <163331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163331/commits/151a0d0c7a5043ae01ae795d7a0897165e0940dc
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/puddletag/default.nix | 23 +++++++++++++++----
 1 file changed, 18 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/audio/puddletag/default.nix b/pkgs/applications/audio/puddletag/default.nix
index efa1d9436100..505c2a4a17c3 100644
--- a/pkgs/applications/audio/puddletag/default.nix
+++ b/pkgs/applications/audio/puddletag/default.nix
@@ -2,26 +2,39 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "puddletag";
-  version = "2.0.1";
+  version = "2.1.1";
 
   src = fetchFromGitHub {
-    owner = "keithgg";
+    owner = "puddletag";
     repo = "puddletag";
     rev = version;
-    sha256 = "sha256-9l8Pc77MX5zFkOqU00HFS8//3Bzd2OMnVV1brmWsNAQ=";
+    hash = "sha256-eilETaFvvPMopIbccV1uLbpD55kHX9KGTCcGVXaHPgM=";
   };
 
-  sourceRoot = "source/source";
-
   nativeBuildInputs = [ wrapQtAppsHook ];
 
   propagatedBuildInputs = [ chromaprint ] ++ (with python3Packages; [
+    python3Packages.chromaprint
     configobj
+    levenshtein
+    lxml
     mutagen
+    pyacoustid
     pyparsing
     pyqt5
   ]);
 
+  postPatch = ''
+    substituteInPlace requirements.txt \
+      --replace "levenshtein==0.16.0" "levenshtein" \
+      --replace "pyparsing==3.0.7" "pyparsing" \
+      --replace "pyqt5==5.15.6" "pyqt5" \
+      --replace "pyqt5-sip==12.9.0" "pyqt5-sip" \
+      --replace "rapidfuzz==1.8.3" "rapidfuzz"
+    # According to PyPi, 'pyqt5-qt5' is a subset of 'pyqt5'.
+    sed -i '/pyqt5-qt5/d' requirements.txt
+  '';
+
   preFixup = ''
     makeWrapperArgs+=("''${qtWrapperArgs[@]}")
   '';
