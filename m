From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] xdgmenumaker: avoid double wrapping
Date: Mon, 06 Jun 2022 15:59:29 +0000
Message-ID: <176568.patch.8a24a370c348@nixpkgs.nixlore.dev>
In-Reply-To: <176568@nixpkgs.nixlore.dev>
References: <176568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176568/commits/8a24a370c348441b0c181ed89050fd31b8ed606d
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
