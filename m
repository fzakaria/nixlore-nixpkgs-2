From: "Chuang Zhu" <git@chuang.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] portfolio-filemanager: 0.9.14 -> 0.9.15
Date: Thu, 23 Mar 2023 14:42:47 +0000
Message-ID: <222738.patch.e32fabacb7db@nixpkgs.nixlore.dev>
In-Reply-To: <222738@nixpkgs.nixlore.dev>
References: <222738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222738/commits/e32fabacb7db7d9da6b889aeeb579e0b37feded6
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../file-managers/portfolio-filemanager/default.nix   | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/file-managers/portfolio-filemanager/default.nix b/pkgs/applications/file-managers/portfolio-filemanager/default.nix
index 770491b4ffa6..dc0475259ec3 100644
--- a/pkgs/applications/file-managers/portfolio-filemanager/default.nix
+++ b/pkgs/applications/file-managers/portfolio-filemanager/default.nix
@@ -13,11 +13,12 @@
 , ninja
 , pkg-config
 , wrapGAppsHook
+, nix-update-script
 }:
 
 python3.pkgs.buildPythonApplication rec {
   pname = "portfolio";
-  version = "0.9.14";
+  version = "0.9.15";
 
   format = "other";
 
@@ -25,7 +26,7 @@ python3.pkgs.buildPythonApplication rec {
     owner = "tchx84";
     repo = "Portfolio";
     rev = "v${version}";
-    hash = "sha256-mrb202ON0B6VlY+U+jN0jJmbT36jQ8krNnuODynaCUA=";
+    hash = "sha256-/OwHeeUjpjm35O7mySoAfKt7Rsp1EK2WE+tfiV3oiQg=";
   };
 
   postPatch = ''
@@ -65,6 +66,12 @@ python3.pkgs.buildPythonApplication rec {
     ln -s dev.tchx84.Portfolio "$out/bin/portfolio"
   '';
 
+  passthru = {
+    updateScript = nix-update-script {
+      attrPath = "portfolio-filemanager";
+    };
+  };
+
   meta = with lib; {
     description = "A minimalist file manager for those who want to use Linux mobile devices";
     homepage = "https://github.com/tchx84/Portfolio";
