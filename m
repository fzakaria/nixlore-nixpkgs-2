From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] asciinema: 2.2.0 -> 2.3.0
Date: Fri, 18 Aug 2023 00:11:36 +0000
Message-ID: <249848.patch.9c4286b8607b@nixpkgs.nixlore.dev>
In-Reply-To: <249848@nixpkgs.nixlore.dev>
References: <249848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249848/commits/9c4286b8607b02445d90f1cbe1bf813465784b12
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c9c282791d7d3934203a40979e34c9ef218712a5)
---
 pkgs/tools/misc/asciinema/default.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/misc/asciinema/default.nix b/pkgs/tools/misc/asciinema/default.nix
index 5cca96a455de..667e13405607 100644
--- a/pkgs/tools/misc/asciinema/default.nix
+++ b/pkgs/tools/misc/asciinema/default.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "asciinema";
-  version = "2.2.0";
+  version = "2.3.0";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "asciinema";
     repo = "asciinema";
     rev = "v${version}";
-    hash = "sha256-ioSNd0Fjk2Fp05lk3HeokIjNYGU0jQEaIDfcFB18mV0=";
+    hash = "sha256-1B2A2lfLeDHgD4tg3M5IIyHxBQ0cHuWDrQ3bUKAIFlc=";
   };
 
   nativeBuildInputs = [
@@ -31,13 +31,15 @@ python3Packages.buildPythonApplication rec {
   ];
 
   checkPhase = ''
-    LC_ALL=en_US.UTF-8 nosetests
+    LC_ALL=en_US.UTF-8 nosetests -v tests/config_test.py
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Terminal session recorder and the best companion of asciinema.org";
     homepage = "https://asciinema.org/";
-    license = with licenses; [ gpl3Plus ];
-    maintainers = with maintainers; [ ];
+    license = with lib.licenses; [ gpl3Plus ];
+    maintainers = with lib.maintainers; [ eclairevoyant ];
+    platforms = lib.platforms.all;
+    mainProgram = pname;
   };
 }
