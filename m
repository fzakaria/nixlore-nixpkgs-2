From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/23] nixos/tests/anbox: Use postmarketOS anbox image
Date: Fri, 04 Jun 2021 02:26:14 +0000
Message-ID: <125600.patch.fdf7b4be1a65@nixpkgs.nixlore.dev>
In-Reply-To: <125600@nixpkgs.nixlore.dev>
References: <125600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125600/commits/fdf7b4be1a659ed8b96586c2fc8ff90850e25feb
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The AArch64 image from anbox will not start.
---
 nixos/tests/anbox.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/tests/anbox.nix b/nixos/tests/anbox.nix
index 62a9272bb585..6522720d9530 100644
--- a/nixos/tests/anbox.nix
+++ b/nixos/tests/anbox.nix
@@ -17,6 +17,9 @@ import ./make-test-python.nix ({ pkgs, ... }:
     test-support.displayManager.auto.user = "alice";
 
     virtualisation.anbox.enable = true;
+    # The AArch64 anbox image will not start.
+    # Meanwhile the postmarketOS images work just fine.
+    virtualisation.anbox.image = pkgs.anbox-postmarketos-image;
     virtualisation.memorySize = 2500;
   };
 
