From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] xdgmenumaker: avoid double wrapping
Date: Fri, 10 Jun 2022 11:39:38 +0000
Message-ID: <177169.patch.1a657e328f56@nixpkgs.nixlore.dev>
In-Reply-To: <177169@nixpkgs.nixlore.dev>
References: <177169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177169/commits/1a657e328f56f210f7ed5c780e20d970c6b0eefc
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8a24a370c348441b0c181ed89050fd31b8ed606d)
---
 pkgs/applications/misc/xdgmenumaker/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/misc/xdgmenumaker/default.nix b/pkgs/applications/misc/xdgmenumaker/default.nix
index 5fa3180f43e6..2028ca1c78e8 100644
--- a/pkgs/applications/misc/xdgmenumaker/default.nix
+++ b/pkgs/applications/misc/xdgmenumaker/default.nix
@@ -23,6 +23,8 @@ python3Packages.buildPythonApplication rec {
 
   strictDeps = false;
 
+  dontWrapGApps = true;
+
   nativeBuildInputs = [
     gobject-introspection
     txt2tags
@@ -46,6 +48,10 @@ python3Packages.buildPythonApplication rec {
     "DESTDIR="
   ];
 
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
   passthru.updateScript = gitUpdater {inherit pname version; };
 
   meta = with lib; {
