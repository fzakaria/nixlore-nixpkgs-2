From: "Scott W. Dunlop" <swdunlop@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] awless: avoid building on aarch64-linux
Date: Fri, 20 May 2022 18:07:11 +0000
Message-ID: <173792.patch.36fd32a735a3@nixpkgs.nixlore.dev>
In-Reply-To: <173792@nixpkgs.nixlore.dev>
References: <173792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173792/commits/36fd32a735a33b07b436919ef1a5191d21983037
X-GitHub-Login: swdunlop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/virtualization/awless/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/virtualization/awless/default.nix b/pkgs/tools/virtualization/awless/default.nix
index 061dd486e0d8..dcf275eac911 100644
--- a/pkgs/tools/virtualization/awless/default.nix
+++ b/pkgs/tools/virtualization/awless/default.nix
@@ -16,7 +16,7 @@ buildGoPackage rec {
   meta = with lib; {
     homepage = "https://github.com/wallix/awless/";
     description = "A Mighty CLI for AWS";
-    platforms = with platforms; linux ++ darwin;
+    platforms = with platforms; [ "i686-linux" "x86_64-linux" ]++ darwin;
     license = licenses.asl20;
     maintainers = with maintainers; [ pradeepchhetri swdunlop ];
   };
