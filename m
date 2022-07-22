From: "Jonas Chevalier" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/development/tools/hclfmt/default.nix
Date: Fri, 22 Jul 2022 13:56:02 +0000
Message-ID: <182472.patch.c8f12b3f4db5@nixpkgs.nixlore.dev>
In-Reply-To: <182472@nixpkgs.nixlore.dev>
References: <182472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182472/commits/c8f12b3f4db5fa5655a0925d24768f8215903010
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Winter <winter@winter.cafe>
---
 pkgs/development/tools/hclfmt/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/hclfmt/default.nix b/pkgs/development/tools/hclfmt/default.nix
index 2a74a7b9f43e..2cb25453dbff 100644
--- a/pkgs/development/tools/hclfmt/default.nix
+++ b/pkgs/development/tools/hclfmt/default.nix
@@ -17,12 +17,10 @@ buildGoModule rec {
   # hclfmt.
   subPackages = [ "cmd/hclfmt" ];
 
-  meta = {
+  meta = with lib; {
     description = "a code formatter for the Hashicorp Configuration Language (HCL) format";
     homepage = "https://github.com/hashicorp/hcl/tree/main/cmd/hclfmt";
-    license = lib.licenses.mpl20;
-    maintainers = [
-      lib.maintainers.zimbatm
-    ];
+    license = licenses.mpl20;
+    maintainers = with maintainers; [ zimbatm ];
   };
 }
