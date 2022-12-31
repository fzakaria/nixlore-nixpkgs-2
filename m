From: "Juanjo Presa" <juanjop@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] urbit: add metadata
Date: Sat, 31 Dec 2022 11:16:47 +0000
Message-ID: <208483.patch.182b5a60c3bf@nixpkgs.nixlore.dev>
In-Reply-To: <208483@nixpkgs.nixlore.dev>
References: <208483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208483/commits/182b5a60c3bf34ae4da8d0260e3447d5f980d5c1
X-GitHub-Login: oneingan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/urbit/urbit.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/misc/urbit/urbit.nix b/pkgs/misc/urbit/urbit.nix
index ac5924107cb7..077bc44a24a4 100644
--- a/pkgs/misc/urbit/urbit.nix
+++ b/pkgs/misc/urbit/urbit.nix
@@ -80,7 +80,12 @@ in stdenv.mkDerivation {
 
   inherit enableParallelBuilding doCheck dontStrip;
 
-  meta = {
+  meta = with lib; {
+    description = "An operating function";
+    homepage = "https://urbit.org";
+    license = licenses.mit;
+    maintainers = with maintainers; [ uningan ];
+    platforms = with platforms; linux;
     debug = enableDebug;
     arguments = lib.optionals enableDebug [ "-g" ];
   };
