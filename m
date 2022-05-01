From: "Madoura" <madouura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/23] nixos/tests/image-contents: if using grub, enable grub
Date: Sun, 01 May 2022 15:25:51 +0000
Message-ID: <171149.patch.b5e191981d23@nixpkgs.nixlore.dev>
In-Reply-To: <171149@nixpkgs.nixlore.dev>
References: <171149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171149/commits/b5e191981d2317bab82cb71c8ed8644d727959a1
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/image-contents.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/image-contents.nix b/nixos/tests/image-contents.nix
index 90908968a7e2..3c4ec69e9ce2 100644
--- a/nixos/tests/image-contents.nix
+++ b/nixos/tests/image-contents.nix
@@ -18,6 +18,7 @@ let
       ../modules/profiles/qemu-guest.nix
       {
         fileSystems."/".device = "/dev/disk/by-label/nixos";
+        boot.loader.grub.enable = true;
         boot.loader.grub.device = "/dev/vda";
         boot.loader.timeout = 0;
       }
