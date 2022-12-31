From: "Juanjo Presa" <juanjop@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] urbit: remove `with` expressions
Date: Sat, 31 Dec 2022 11:16:53 +0000
Message-ID: <208483.patch.713177b82e02@nixpkgs.nixlore.dev>
In-Reply-To: <208483@nixpkgs.nixlore.dev>
References: <208483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208483/commits/713177b82e02faa2ef84a1e1ffae79f87d7933b5
X-GitHub-Login: oneingan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/urbit/urbit.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/misc/urbit/urbit.nix b/pkgs/misc/urbit/urbit.nix
index 2f841be45524..994df8efdb4c 100644
--- a/pkgs/misc/urbit/urbit.nix
+++ b/pkgs/misc/urbit/urbit.nix
@@ -68,11 +68,11 @@ in stdenv.mkDerivation {
 
   inherit enableParallelBuilding doCheck dontStrip;
 
-  meta = with lib; {
+  meta = {
     description = "An operating function";
     homepage = "https://urbit.org";
-    license = licenses.mit;
-    maintainers = with maintainers; [ uningan ];
-    platforms = with platforms; linux;
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.uningan ];
+    platforms = lib.platforms.linux;
   };
 }
