From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update pkgs/tools/networking/goflow2/default.nix
Date: Wed, 17 May 2023 13:32:56 +0000
Message-ID: <232430.patch.2c9cee29214e@nixpkgs.nixlore.dev>
In-Reply-To: <232430@nixpkgs.nixlore.dev>
References: <232430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232430/commits/2c9cee29214e28413e1d7b62e4733ff71f4588ec
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: figsoda <figsoda@pm.me>
---
 pkgs/tools/networking/goflow2/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/tools/networking/goflow2/default.nix b/pkgs/tools/networking/goflow2/default.nix
index e20f3d8afff7..ecffb46b54ee 100644
--- a/pkgs/tools/networking/goflow2/default.nix
+++ b/pkgs/tools/networking/goflow2/default.nix
@@ -14,6 +14,12 @@ buildGoModule rec {
     hash = "sha256-YZuF3O1/Ycn2gFK9i1D/W8F16B6NEift5PYbv8yqUHk=";
   };
 
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=main.version=${version}"
+  ];
+
   vendorHash = "sha256-c40N6SAym9dpCuGb5I7t9sJBde2r552obot3drYCjB4=";
 
   meta = with lib; {
