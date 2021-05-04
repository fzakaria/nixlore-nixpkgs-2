From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] profiles/all-hardware.nix: Add support for Allwinner hardware
Date: Tue, 04 May 2021 17:29:59 +0000
Message-ID: <121720.patch.5bc36c1b3018@nixpkgs.nixlore.dev>
In-Reply-To: <121720@nixpkgs.nixlore.dev>
References: <121720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121720/commits/5bc36c1b3018b34a561e1257ce7b80fd506c6587
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/profiles/all-hardware.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/modules/profiles/all-hardware.nix b/nixos/modules/profiles/all-hardware.nix
index b2dd488908a7..0af87fa621a5 100644
--- a/nixos/modules/profiles/all-hardware.nix
+++ b/nixos/modules/profiles/all-hardware.nix
@@ -58,6 +58,15 @@ in
 
       # Allows using framebuffer configured by the initial boot firmware
       "simplefb"
+
+      # Allwinner support
+
+      # Required for early KMS
+      "sun4i-drm"
+      "sun8i-mixer" # Audio, but required for kms
+
+      # PWM for the backlight
+      "pwm-sun4i"
     ];
 
   # Include lots of firmware.
