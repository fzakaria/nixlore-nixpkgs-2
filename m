From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@sap.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] polychromatic: fix qt wrapper
Date: Fri, 25 Nov 2022 20:36:38 +0000
Message-ID: <202908.patch.fd9fef233ab2@nixpkgs.nixlore.dev>
In-Reply-To: <202908@nixpkgs.nixlore.dev>
References: <202908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202908/commits/fd9fef233ab2fea7adebd152e71f881f5b0d26c8
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before the qt wrapper did nothing because dontWrapQtApps was set but the
arguments where not used anywhere.
---
 pkgs/applications/misc/polychromatic/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/polychromatic/default.nix b/pkgs/applications/misc/polychromatic/default.nix
index fc6b6a1e2d4a..4dd441ad7ca6 100644
--- a/pkgs/applications/misc/polychromatic/default.nix
+++ b/pkgs/applications/misc/polychromatic/default.nix
@@ -41,7 +41,7 @@ python3Packages.buildPythonApplication rec {
     scripts/build-styles.sh
   '';
 
-  nativeBuildInputs = with python3Packages; [
+  nativeBuildInputs = [
     gettext
     gobject-introspection
     meson
@@ -67,6 +67,7 @@ python3Packages.buildPythonApplication rec {
 
   makeWrapperArgs = [
     "\${gappsWrapperArgs[@]}"
+    "\${qtWrapperArgs[@]}"
   ];
 
   meta = with lib; {
