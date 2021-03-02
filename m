From: "Luigi Sartor Piucco" <luigipiucco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/steam: enable 64 bit DRI by default
Date: Tue, 02 Mar 2021 20:22:21 +0000
Message-ID: <114884.patch.7362bccc8271@nixpkgs.nixlore.dev>
In-Reply-To: <114884@nixpkgs.nixlore.dev>
References: <114884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114884/commits/7362bccc8271845383acbc7addc654389f0ff509
X-GitHub-Login: LuigiPiucco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/steam.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
index 6e9b7729ad6d..6b805c374a01 100644
--- a/nixos/modules/programs/steam.nix
+++ b/nixos/modules/programs/steam.nix
@@ -17,6 +17,7 @@ in {
   config = mkIf cfg.enable {
     hardware.opengl = { # this fixes the "glXChooseVisual failed" bug, context: https://github.com/NixOS/nixpkgs/issues/47932
       enable = true;
+      driSupport = true;
       driSupport32Bit = true;
     };
 
