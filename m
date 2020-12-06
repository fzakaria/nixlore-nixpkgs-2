From: "Sebastian Zivota" <sebastian.zivota@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] vulkan-validation-layers: fix bug related to XDG_DATA_DIRS
Date: Sun, 06 Dec 2020 18:46:01 +0000
Message-ID: <106085.patch.7e1d367b22b8@nixpkgs.nixlore.dev>
In-Reply-To: <106085@nixpkgs.nixlore.dev>
References: <106085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106085/commits/7e1d367b22b81f037d2d71c1411383dab4712f2e
X-GitHub-Login: loewenheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/vulkan-validation-layers/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/vulkan-validation-layers/default.nix b/pkgs/development/tools/vulkan-validation-layers/default.nix
index 6e89f03e5137..f9be1746addd 100644
--- a/pkgs/development/tools/vulkan-validation-layers/default.nix
+++ b/pkgs/development/tools/vulkan-validation-layers/default.nix
@@ -88,7 +88,8 @@ stdenv.mkDerivation rec {
 
   # Help vulkan-loader find the validation layers
   setupHook = writeText "setup-hook" ''
-    export XDG_DATA_DIRS=@out@/share:$XDG_DATA_DIRS
+    addToSearchPath XDG_DATA_DIRS @out@/share
+    export XDG_DATA_DIRS
   '';
 
   # Include absolute paths to layer libraries in their associated
