From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] eggnog-mapper: cleanup
Date: Fri, 09 Jun 2023 16:45:32 +0000
Message-ID: <236882.patch.ce3d695af815@nixpkgs.nixlore.dev>
In-Reply-To: <236882@nixpkgs.nixlore.dev>
References: <236882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236882/commits/ce3d695af815573b0e28d0d0c8834b83543bcda5
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add pythonRelaxDepsHook
- add changelog to meta
- move wget to buildInputs
---
 .../science/biology/eggnog-mapper/default.nix | 20 +++++++++----------
 1 file changed, 9 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/science/biology/eggnog-mapper/default.nix b/pkgs/applications/science/biology/eggnog-mapper/default.nix
index ead6983d5e6a..f96d729f72df 100644
--- a/pkgs/applications/science/biology/eggnog-mapper/default.nix
+++ b/pkgs/applications/science/biology/eggnog-mapper/default.nix
@@ -18,27 +18,24 @@ python3Packages.buildPythonApplication rec {
     hash = "sha256-+luxXQmtGufYrA/9Ak3yKzbotOj2HM3vhIoOxE+Ty1U=";
   };
 
-  postPatch = ''
-    # Not a great solution...
-    substituteInPlace setup.cfg \
-      --replace "==" ">="
-  '';
-
-  nativeBuildInputs = lib.optionals stdenv.isLinux [
+  nativeBuildInputs = with python3Packages; [
+    pythonRelaxDepsHook
+  ] ++ lib.optionals stdenv.isLinux [
     autoPatchelfHook
   ];
 
   buildInputs = [
+    wget
     zlib
   ];
 
-  propagatedBuildInputs = [
-    wget
-  ] ++ (with python3Packages; [
+  propagatedBuildInputs = with python3Packages; [
     biopython
     psutil
     xlsxwriter
-  ]);
+  ];
+
+  pythonRelaxDeps = true;
 
   # Tests rely on some of the databases being available, which is not bundled
   # with this package as (1) in total, they represent >100GB of data, and (2)
@@ -49,6 +46,7 @@ python3Packages.buildPythonApplication rec {
     description = "Fast genome-wide functional annotation through orthology assignment";
     license = licenses.agpl3Only;
     homepage = "https://github.com/eggnogdb/eggnog-mapper/wiki";
+    changelog = "https://github.com/eggnogdb/eggnog-mapper/releases/tag/${src.rev}";
     maintainers = with maintainers; [ luispedro ];
   };
 }
