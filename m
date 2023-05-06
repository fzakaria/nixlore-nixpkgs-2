From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xc: fix version, add figsoda as a maintainer
Date: Sat, 06 May 2023 13:30:11 +0000
Message-ID: <230339.patch.1d5d9105a969@nixpkgs.nixlore.dev>
In-Reply-To: <230339@nixpkgs.nixlore.dev>
References: <230339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230339/commits/1d5d9105a9699e2fef7a775f014b73606e25717e
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/xc/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/xc/default.nix b/pkgs/development/tools/xc/default.nix
index 5d9f46620abd..3c5882859e5a 100644
--- a/pkgs/development/tools/xc/default.nix
+++ b/pkgs/development/tools/xc/default.nix
@@ -13,10 +13,16 @@ buildGoModule rec {
 
   vendorHash = "sha256-hCdIO377LiXFKz0GfCmAADTPfoatk8YWzki7lVP3yLw=";
 
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=main.version=${version}"
+  ];
+
   meta = with lib; {
     homepage = "https://xcfile.dev/";
     description = "Markdown defined task runner";
     license = licenses.mit;
-    maintainers = with maintainers; [ joerdav ];
+    maintainers = with maintainers; [ figsoda joerdav ];
   };
 }
