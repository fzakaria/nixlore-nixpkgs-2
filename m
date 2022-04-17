From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] portfolio-filemanager: 0.9.12 -> 0.9.14
Date: Sun, 17 Apr 2022 16:28:13 +0000
Message-ID: <169074.patch.8b6adabeefc7@nixpkgs.nixlore.dev>
In-Reply-To: <169074@nixpkgs.nixlore.dev>
References: <169074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169074/commits/8b6adabeefc7171b4c1dbdae631658292afe621b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/tchx84/Portfolio/blob/v0.9.14/CHANGELOG.md
---
 pkgs/applications/misc/portfolio-filemanager/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/portfolio-filemanager/default.nix b/pkgs/applications/misc/portfolio-filemanager/default.nix
index b7cd7c0e1170..48039b64fb60 100644
--- a/pkgs/applications/misc/portfolio-filemanager/default.nix
+++ b/pkgs/applications/misc/portfolio-filemanager/default.nix
@@ -17,7 +17,7 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "portfolio";
-  version = "0.9.12";
+  version = "0.9.14";
 
   format = "other";
 
@@ -25,7 +25,7 @@ python3.pkgs.buildPythonApplication rec {
     owner = "tchx84";
     repo = "Portfolio";
     rev = "v${version}";
-    sha256 = "sha256-P+XQRIL2DepoOSVElxVxMihqxdxwLVnvXuraZN8L7z8=";
+    hash = "sha256-mrb202ON0B6VlY+U+jN0jJmbT36jQ8krNnuODynaCUA=";
   };
 
   postPatch = ''
@@ -56,6 +56,10 @@ python3.pkgs.buildPythonApplication rec {
     pygobject3
   ];
 
+  checkPhase = ''
+    meson test
+  '';
+
   postInstall = ''
     ln -s dev.tchx84.Portfolio "$out/bin/portfolio"
   '';
