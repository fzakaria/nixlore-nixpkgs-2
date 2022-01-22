From: "gbtb" <goodbetterthebeast3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tortoisehg: added smoke test for thg
Date: Sat, 22 Jan 2022 08:57:32 +0000
Message-ID: <156146.patch.effc1efb8134@nixpkgs.nixlore.dev>
In-Reply-To: <156146@nixpkgs.nixlore.dev>
References: <156146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156146/commits/effc1efb81346415bceb2e3f75993418cda936f1
X-GitHub-Login: gbtb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/tortoisehg/default.nix     | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/version-management/tortoisehg/default.nix b/pkgs/applications/version-management/tortoisehg/default.nix
index 3e1b6e4cd8cb..2b7e9b0328ca 100644
--- a/pkgs/applications/version-management/tortoisehg/default.nix
+++ b/pkgs/applications/version-management/tortoisehg/default.nix
@@ -19,7 +19,7 @@ python3Packages.buildPythonApplication rec {
     ];
     nativeBuildInputs = [ qt5.wrapQtAppsHook ];
 
-    doCheck = false; # tests fail with "thg: cannot connect to X server"
+    doCheck = true;
     postInstall = ''
       mkdir -p $out/share/doc/tortoisehg
       cp COPYING.txt $out/share/doc/tortoisehg/Copying.txt
@@ -29,8 +29,17 @@ python3Packages.buildPythonApplication rec {
     '';
 
     checkPhase = ''
-      echo "test: thg version"
-      $out/bin/thg version
+      export QT_QPA_PLATFORM=offscreen
+      echo "test: thg smoke test"
+      $out/bin/thg -h > help.txt &
+      sleep 1s
+      if grep "list of commands" help.txt; then
+        echo "thg help output was captured. Seems like package in a working state."
+        exit 0
+      else
+        echo "thg help output was not captured. Seems like package is broken."
+        exit 1
+      fi
     '';
 
     passthru.mercurial = tortoiseMercurial;
