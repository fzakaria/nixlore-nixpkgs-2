From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] python3Packages.shiboken6: enable strictDeps
Date: Sun, 13 Dec 2026 20:26:23 +0000
Message-ID: <602001.patch.f16b3281e3f9@nixpkgs.nixlore.dev>
In-Reply-To: <602001@nixpkgs.nixlore.dev>
References: <602001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602001/commits/f16b3281e3f9ebd57353a18c8e0888ffd959f48d
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/shiboken6/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/shiboken6/default.nix b/pkgs/development/python-modules/shiboken6/default.nix
index b5b9a8e98ac1..2106e0c6ec77 100644
--- a/pkgs/development/python-modules/shiboken6/default.nix
+++ b/pkgs/development/python-modules/shiboken6/default.nix
@@ -54,10 +54,14 @@ stdenv'.mkDerivation (finalAttrs: {
   postInstall = ''
     cd ../../..
     chmod +w .
-    python3 setup.py egg_info --build-type=shiboken6
+    # setup.py looks for qtpaths6 on PATH, where strictDeps does not put qtbase
+    python3 setup.py egg_info --build-type=shiboken6 \
+      --qtpaths=${lib.getExe' python.pkgs.qt6.qtbase "qtpaths6"}
     cp -r shiboken6.egg-info $out/${python.sitePackages}/
   '';
 
+  strictDeps = true;
+
   dontWrapQtApps = true;
 
   meta = {
