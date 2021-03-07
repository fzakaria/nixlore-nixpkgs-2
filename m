From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/79] quodlibet: switch to disabledTestPaths
Date: Sun, 07 Mar 2021 21:00:51 +0000
Message-ID: <115365.patch.22690c29c991@nixpkgs.nixlore.dev>
In-Reply-To: <115365@nixpkgs.nixlore.dev>
References: <115365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115365/commits/22690c29c991370734e513a05879aea96e4e5731
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/quodlibet/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/audio/quodlibet/default.nix b/pkgs/applications/audio/quodlibet/default.nix
index 571097ad4786..52cb4bd5e70d 100644
--- a/pkgs/applications/audio/quodlibet/default.nix
+++ b/pkgs/applications/audio/quodlibet/default.nix
@@ -35,18 +35,18 @@ python3.pkgs.buildPythonApplication rec {
 
   LC_ALL = "en_US.UTF-8";
 
-  pytestFlags = lib.optionals (xineBackend || !withGstPlugins) [
-    "--ignore=tests/plugin/test_replaygain.py"
+  disabledTestPaths = lib.optionals (xineBackend || !withGstPlugins) [
+    "tests/plugin/test_replaygain.py"
   ] ++ [
     # requires networking
-    "--ignore=tests/test_browsers_iradio.py"
+    "tests/test_browsers_iradio.py"
     # the default theme doesn't have the required icons
-    "--ignore=tests/plugin/test_trayicon.py"
+    "tests/plugin/test_trayicon.py"
     # upstream does actually not enforce source code linting
-    "--ignore=tests/quality"
+    "tests/quality"
     # build failure on Arch Linux
     # https://github.com/NixOS/nixpkgs/pull/77796#issuecomment-575841355
-    "--ignore=tests/test_operon.py"
+    "tests/test_operon.py"
   ];
 
   checkPhase = ''
