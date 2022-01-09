From: "Alexander Khodyrev" <a@akho.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shotcut: add wrapGAppsHook
Date: Sun, 09 Jan 2022 19:07:06 +0000
Message-ID: <154177.patch.ea47f3d004cf@nixpkgs.nixlore.dev>
In-Reply-To: <154177@nixpkgs.nixlore.dev>
References: <154177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154177/commits/ea47f3d004cf245cb82b4d0a6c1b6830abf830ef
X-GitHub-Login: akho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/shotcut/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/video/shotcut/default.nix b/pkgs/applications/video/shotcut/default.nix
index 5abc6c47a134..239ab7c538a3 100644
--- a/pkgs/applications/video/shotcut/default.nix
+++ b/pkgs/applications/video/shotcut/default.nix
@@ -17,6 +17,7 @@
 , qmake
 , qttools
 , gitUpdater
+, wrapGAppsHook
 }:
 
 assert lib.versionAtLeast mlt.version "6.24.0";
@@ -32,7 +33,7 @@ mkDerivation rec {
     sha256 = "1y46n5gmlayfl46l0vhg5g5dbbc0sg909mxb68sia0clkaas8xrh";
   };
 
-  nativeBuildInputs = [ pkg-config qmake ];
+  nativeBuildInputs = [ pkg-config qmake wrapGAppsHook ];
   buildInputs = [
     SDL2
     frei0r
@@ -74,6 +75,12 @@ mkDerivation rec {
     cp -r src/qml $out/share/shotcut/
   '';
 
+  dontWrapGApps = true;
+
+  preFixup = ''
+    qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
   passthru.updateScript = gitUpdater {
     rev-prefix = "v";
   };
