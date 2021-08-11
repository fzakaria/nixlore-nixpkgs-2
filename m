From: "DavHau" <hsngrmpf+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cryptpad: add meta longDescription and mainProgram
Date: Wed, 11 Aug 2021 21:08:29 +0000
Message-ID: <133546.patch.593dba2496e6@nixpkgs.nixlore.dev>
In-Reply-To: <133546@nixpkgs.nixlore.dev>
References: <133546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133546/commits/593dba2496e6dba2d1692e8dff08bacaa611ac92
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/cryptpad/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/web-apps/cryptpad/default.nix b/pkgs/servers/web-apps/cryptpad/default.nix
index 3cb15c1e9765..4e8daf38453c 100644
--- a/pkgs/servers/web-apps/cryptpad/default.nix
+++ b/pkgs/servers/web-apps/cryptpad/default.nix
@@ -75,7 +75,15 @@ let
       chmod +x $out/bin/cryptpad
     '';
 
-    meta.maintainers = with lib.maintainers; [ davhau ];
+    meta = {
+      longDescription = ''
+        CryptPad is a collaboration suite that is end-to-end-encrypted and open-source.
+        It is built to enable collaboration, synchronizing changes to documents in real time.
+        Because all data is encrypted, the service and its administrators have no way of seeing the content being edited and stored.
+      '';
+      maintainers = with lib.maintainers; [ davhau ];
+      mainProgram = "cryptpad";
+    };
 
   };
 in
