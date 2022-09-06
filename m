From: "Ankit Raj Pandey" <25336974+anpandey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] github ui apply suggestions
Date: Tue, 06 Sep 2022 03:27:44 +0000
Message-ID: <189950.patch.74047d4fd916@nixpkgs.nixlore.dev>
In-Reply-To: <189950@nixpkgs.nixlore.dev>
References: <189950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189950/commits/74047d4fd916603663a69abc5aec2146ee36b732
X-GitHub-Login: anpandey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Peder Bergebakken Sundt <pbsds@hotmail.com>
---
 pkgs/tools/misc/pywb/default.nix | 23 +++++++++++------------
 1 file changed, 11 insertions(+), 12 deletions(-)

diff --git a/pkgs/tools/misc/pywb/default.nix b/pkgs/tools/misc/pywb/default.nix
index 60341b8e1d6b..da7f7295dec1 100644
--- a/pkgs/tools/misc/pywb/default.nix
+++ b/pkgs/tools/misc/pywb/default.nix
@@ -17,14 +17,17 @@ python3.pkgs.buildPythonApplication rec {
 
   patches = [ ./pywb.patch ];
 
-  postPatch = ''
-    substituteInPlace requirements.txt \
-      --replace "jinja2<3.0.0" "jinja2" \
-      --replace "redis<3.0" "redis" \
-      --replace "markupsafe<2.1.0" "markupsafe" \
-      --replace "fakeredis<1.0" "fakeredis" \
-      --replace "gevent==21.12.0" "gevent"
-  '';
+  nativeBuildInputs = with python3.pkgs; [
+    pythonRelaxDepsHook
+  ];
+
+  pythonRelaxDeps = [
+    "jinja2"
+    "redis"
+    "markupsafe"
+    "fakeredis"
+    "gevent"
+  ];
 
   propagatedBuildInputs = with python3.pkgs; [
     brotlipy
@@ -52,10 +55,6 @@ python3.pkgs.buildPythonApplication rec {
 
   nativeCheckInputs = with python3.pkgs; [
     pytestCheckHook
-  ];
-
-  checkInputs = with python3.pkgs; [
-    pytest
     mock
     webtest
     urllib3
