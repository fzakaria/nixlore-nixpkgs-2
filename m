From: "Matthias Thym" <git@thym.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] clickup: 2.0.23 -> 3.1.2
Date: Mon, 02 Jan 2023 10:49:40 +0000
Message-ID: <208733.patch.6675fcd5ec8f@nixpkgs.nixlore.dev>
In-Reply-To: <208733@nixpkgs.nixlore.dev>
References: <208733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208733/commits/6675fcd5ec8f85c5345fe334675de39294b659b3
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

clickup: add aarch64-darwin support
---
 pkgs/applications/office/clickup/default.nix | 65 ++++++++++----------
 1 file changed, 32 insertions(+), 33 deletions(-)

diff --git a/pkgs/applications/office/clickup/default.nix b/pkgs/applications/office/clickup/default.nix
index 77d71bc26ee1..9550cc0f5875 100644
--- a/pkgs/applications/office/clickup/default.nix
+++ b/pkgs/applications/office/clickup/default.nix
@@ -1,33 +1,25 @@
 { lib, stdenv, fetchurl, appimageTools, makeWrapper, undmg, unzip }:
 
 let
-  inherit (stdenv.hostPlatform) system;
   pname = "clickup";
-  name = "clickup-desktop";
-  appname = "ClickUp";
-  version = "2.0.23";
-
-  platform = {
-    i386-linux = "i386";
-    x86_64-linux = "x86_64";
-    x86_64-darwin = "mac";
-  }.${stdenv.hostPlatform.system};
+  name = "ClickUp";
+  version = "3.1.2";
 
-  extension = {
-    i386-linux = "AppImage";
-    x86_64-linux = "AppImage";
-    x86_64-darwin = "dmg";
-  }.${stdenv.hostPlatform.system};
-
-  sha256 = {
-    i386-linux = "16r9qia1ryyziiglvfkx38g6y7s582sx0hv2sa9wkq0w331zyf82";
-    x86_64-linux = "0wm9vas2a99229snjc5z04yknyl9w10rv61ca17n6kd46xng0d17";
-    x86_64-darwin = "0dwn3b77vh7yq25xdhbffalqdxh8nqg875cn4v5pc4mf1khqd0nm";
-  }.${stdenv.hostPlatform.system};
+  inherit (stdenv.hostPlatform) system;
+  throwSystem = throw "Unsupported system: ${system}";
 
   src = fetchurl {
-    url = "https://github.com/clickup/clickup-release/releases/download/v${version}/${name}-${version}-${platform}.${extension}";
-    inherit sha256;
+    url = {
+      x86_64-linux = "https://desktop.clickup.com/linux/${name}-{version}.AppImage";
+      x86_64-darwin = "https://desktop.clickup.com/mac/dmg/x64/${name}%20${version}-x64.dmg";
+      aarch64-darwin = "https://desktop.clickup.com/mac/dmg/arm64/${name}%20${version}-arm64.dmg";
+    }.${system} or throwSystem;
+
+    sha256 = {
+      x86_64-linux = "0rk382mbzraqd3gisqbdprl9i1fsf2vrqhagwkczpagxab9yqjs2";
+      x86_64-darwin = "11lvysh36431ryipkip193rlr4id8fas48x304s82kj1g4ipz7n9";
+      aarch64-darwin = "1b2adpcin428420bq917334ak2j76l98sdv71vh7jx5x8gc7lyv6";
+    }.${system} or throwSystem;
   };
 
   appimageContents = appimageTools.extract {
@@ -36,16 +28,19 @@ let
 
   meta = with lib; {
     description = "An all-in-one project management platform";
-    longDescription = "ClickUp is an all-in-one project management platform that eliminates the need of using more than one tool for your organization’s workflow. Its features include Kanban boards, recurring tasks, task time tracking, MarkDown support, Gantt charts, Scrum boards, calendar management etc.";
+    longDescription = ''ClickUp is an all-in-one project management platform that eliminates the need of using
+      more than one tool for your organization’s workflow. Its features include Kanban boards, recurring tasks,
+      task time tracking, MarkDown support, Gantt charts, Scrum boards, calendar management etc.
+    '';
     homepage = "https://clickup.com/";
-    downloadPage = "https://github.com/clickup/clickup-release/releases";
+    downloadPage = "https://clickup.com/download";
     license = licenses.unfree;
     maintainers = with maintainers; [ totoroot ];
   };
 
   linux = appimageTools.wrapType2 {
     inherit pname version src;
-    meta = meta // { platforms = [ "x86_64-linux" "aarch64-linux" ]; };
+    meta = meta // { platforms = [ "x86_64-linux" ]; };
     extraInstallCommands = ''
       install -m 444 -D ${appimageContents}/${name}.desktop -t $out/share/applications
       substituteInPlace $out/share/applications/${name}.desktop \
@@ -55,14 +50,18 @@ let
   };
 
   darwin = stdenv.mkDerivation {
-    inherit pname appname version src;
-    meta = meta // { platforms = [ "x86_64-darwin" ]; };
-    sourceRoot = "${appname}.app";
-    nativeBuildInputs = [ makeWrapper undmg unzip ];
+    inherit pname version src;
+    meta = meta // { platforms = [ "x86_64-darwin" "aarch64-darwin" ]; };
+    sourceRoot = "${name}.app";
+    nativeBuildInputs = [
+      makeWrapper
+      undmg
+      unzip
+    ];
     installPhase = ''
-      mkdir -p $out/{Applications/${appname}.app,bin}
-      cp -R . $out/Applications/${appname}.app
-      makeWrapper $out/Applications/${appname}.app/Contents/MacOS/${appname} $out/bin/${pname}
+      mkdir -p $out/{Applications/${name}.app,bin}
+      cp -R . $out/Applications/${name}.app
+      makeWrapper $out/Applications/${name}.app/Contents/MacOS/${name} $out/bin/${pname}
     '';
   };
 in
