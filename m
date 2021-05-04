From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] profiles/all-hardware.nix: Add modules for integrated displays
Date: Tue, 04 May 2021 17:30:00 +0000
Message-ID: <121720.patch.a8af02fe6d1d@nixpkgs.nixlore.dev>
In-Reply-To: <121720@nixpkgs.nixlore.dev>
References: <121720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121720/commits/a8af02fe6d1d7f187fca0b54159eb8eeb87dbfc4
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Namely, this is used by the pinebook's display
---
 nixos/modules/profiles/all-hardware.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/modules/profiles/all-hardware.nix b/nixos/modules/profiles/all-hardware.nix
index 0af87fa621a5..78557797ebc1 100644
--- a/nixos/modules/profiles/all-hardware.nix
+++ b/nixos/modules/profiles/all-hardware.nix
@@ -67,6 +67,15 @@ in
 
       # PWM for the backlight
       "pwm-sun4i"
+
+      # Misc. uncategorized hardware
+
+      # Used for some platform's integrated displays
+      "panel-simple"
+      "pwm-bl"
+
+      # Misc "weak" dependencies
+      "analogix-anx6345" # For DP or eDP (e.g. integrated display)
     ];
 
   # Include lots of firmware.
