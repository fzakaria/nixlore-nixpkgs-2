From: "Ryan Housand" <rhousand@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] gickup: init at 0.10.18
Date: Tue, 15 Aug 2023 21:50:38 +0000
Message-ID: <249406.patch.04e4ce949038@nixpkgs.nixlore.dev>
In-Reply-To: <249406@nixpkgs.nixlore.dev>
References: <249406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249406/commits/04e4ce9490388a9aa221c47b0919a1b55b734a96
X-GitHub-Login: rhousand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/backup/gickup/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/backup/gickup/default.nix b/pkgs/tools/backup/gickup/default.nix
index dd7f0c645c8c..e42e4ae28e92 100644
--- a/pkgs/tools/backup/gickup/default.nix
+++ b/pkgs/tools/backup/gickup/default.nix
@@ -1,20 +1,23 @@
 { lib
 , buildGoModule
 , fetchFromGitHub
+, nix-update-script
 }:
 
 buildGoModule rec {
   pname = "gickup";
-  version = "0.10.17";
+  version = "0.10.18";
 
   src = fetchFromGitHub {
     owner = "cooperspencer";
     repo = "gickup";
-    rev = "v${version}";
-    hash = "sha256-tiQmb7bBWb99k23lS+d+YR14y4YeYPWqccl/2DLv7Dk=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-9qaGPmrBA/VdXF9D4eSfjZ3xYBSbPKpwG9t2q37sq3I=";
   };
 
-  vendorHash = "sha256-DWGrs/ZKMKgVfwU7W+dktLELbW9Co7cmDy9pWVP5p2w=";
+  vendorHash = "sha256-uDZCeIdyx60XJ3Cu2M4HocfDysOu5Edp81/eUf45NcE=";
+
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     description = "Tool to backup repositories";
