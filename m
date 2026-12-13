From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] python3Packages.shiboken6-generator: enable strictDeps
Date: Sun, 13 Dec 2026 20:26:22 +0000
Message-ID: <602001.patch.b654eecfd401@nixpkgs.nixlore.dev>
In-Reply-To: <602001@nixpkgs.nixlore.dev>
References: <602001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602001/commits/b654eecfd401e0088f2457cbc912d7e79a8bd5aa
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/shiboken6-generator/default.nix          | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/shiboken6-generator/default.nix b/pkgs/development/python-modules/shiboken6-generator/default.nix
index 220e1eee47f0..99eb81017afa 100644
--- a/pkgs/development/python-modules/shiboken6-generator/default.nix
+++ b/pkgs/development/python-modules/shiboken6-generator/default.nix
@@ -47,12 +47,16 @@ stdenv'.mkDerivation (finalAttrs: {
     "-Dis_pyside6_superproject_build=1"
   ];
 
+  strictDeps = true;
+
   dontWrapQtApps = true;
 
   postInstall = ''
     cd ../../..
     chmod +w .
-    python3 setup.py egg_info --build-type=shiboken6-generator
+    # setup.py looks for qtpaths6 on PATH, where strictDeps does not put qtbase
+    python3 setup.py egg_info --build-type=shiboken6-generator \
+      --qtpaths=${lib.getExe' python.pkgs.qt6.qtbase "qtpaths6"}
     cp -r shiboken6_generator.egg-info $out/${python.sitePackages}/
   '';
 
