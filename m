From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] profiles/all-hardware.nix: Add simplefb for AArch64
Date: Tue, 04 May 2021 17:29:58 +0000
Message-ID: <121720.patch.c60de9291772@nixpkgs.nixlore.dev>
In-Reply-To: <121720@nixpkgs.nixlore.dev>
References: <121720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121720/commits/c60de9291772c4186dda97da576039e6c7037b4d
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/profiles/all-hardware.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/modules/profiles/all-hardware.nix b/nixos/modules/profiles/all-hardware.nix
index d460c52dbefd..b2dd488908a7 100644
--- a/nixos/modules/profiles/all-hardware.nix
+++ b/nixos/modules/profiles/all-hardware.nix
@@ -51,6 +51,13 @@ in
 
       # Hyper-V support.
       "hv_storvsc"
+    ] ++ lib.optionals pkgs.stdenv.isAarch64 [
+      # Most of the following falls into two categories:
+      #  - early KMS / early display
+      #  - early storage (e.g. USB) support
+
+      # Allows using framebuffer configured by the initial boot firmware
+      "simplefb"
     ];
 
   # Include lots of firmware.
