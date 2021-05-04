From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] profiles/all-hardware.nix: Add power regulator modules
Date: Tue, 04 May 2021 17:30:01 +0000
Message-ID: <121720.patch.a846d198316d@nixpkgs.nixlore.dev>
In-Reply-To: <121720@nixpkgs.nixlore.dev>
References: <121720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121720/commits/a846d198316d9522b7456f4b54779df1cd4f13a5
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is used on some allwinner platforms, and is a weak dependency for
USB to work.
---
 nixos/modules/profiles/all-hardware.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/profiles/all-hardware.nix b/nixos/modules/profiles/all-hardware.nix
index 78557797ebc1..e3ec50f9e789 100644
--- a/nixos/modules/profiles/all-hardware.nix
+++ b/nixos/modules/profiles/all-hardware.nix
@@ -74,6 +74,11 @@ in
       "panel-simple"
       "pwm-bl"
 
+      # Power supply drivers, some platforms need them for USB
+      "axp20x-ac-power"
+      "axp20x-battery"
+      "pinctrl-axp209"
+
       # Misc "weak" dependencies
       "analogix-anx6345" # For DP or eDP (e.g. integrated display)
     ];
