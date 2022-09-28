From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] corrscope: Add meta.mainProgram & version test
Date: Wed, 28 Sep 2022 14:33:40 +0000
Message-ID: <193339.patch.186967409006@nixpkgs.nixlore.dev>
In-Reply-To: <193339@nixpkgs.nixlore.dev>
References: <193339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193339/commits/1869674090060486b671f8d98c144fb6b1cabe8b
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/corrscope/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/applications/video/corrscope/default.nix b/pkgs/applications/video/corrscope/default.nix
index d84d86436a83..36878980b048 100644
--- a/pkgs/applications/video/corrscope/default.nix
+++ b/pkgs/applications/video/corrscope/default.nix
@@ -5,6 +5,8 @@
 , wrapQtAppsHook
 , ffmpeg
 , qtbase
+, testers
+, corrscope
 }:
 
 mkDerivationWith python3Packages.buildPythonApplication rec {
@@ -57,6 +59,14 @@ mkDerivationWith python3Packages.buildPythonApplication rec {
     )
   '';
 
+  passthru.tests.version = testers.testVersion {
+    package = corrscope;
+    # Tries writing to
+    # - $HOME/.local/share/corrscope on Linux
+    # - $HOME/Library/Application Support/corrscope on Darwin
+    command = "env HOME=$TMPDIR ${lib.getExe corrscope} --version";
+  };
+
   meta = with lib; {
     description = "Render wave files into oscilloscope views, featuring advanced correlation-based triggering algorithm";
     longDescription = ''
@@ -70,5 +80,6 @@ mkDerivationWith python3Packages.buildPythonApplication rec {
     license = licenses.bsd2;
     maintainers = with maintainers; [ OPNA2608 ];
     platforms = platforms.all;
+    mainProgram = "corr";
   };
 }
