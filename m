From: "Edmund Wu" <fangkazuto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "libinput: ensure that we only apply touchpad options to touchpads"
Date: Sun, 21 Jun 2020 00:48:44 +0000
Message-ID: <91206.patch.00f7558225d6@nixpkgs.nixlore.dev>
In-Reply-To: <91206@nixpkgs.nixlore.dev>
References: <91206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91206/commits/00f7558225d6e12cd59397a213ac8bb2dcd60205
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 912a58428c71ca73426c25c9d4eac69f119a0517.
---
 nixos/modules/services/x11/hardware/libinput.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/x11/hardware/libinput.nix b/nixos/modules/services/x11/hardware/libinput.nix
index 48543d15499b..9548ecb8ef6d 100644
--- a/nixos/modules/services/x11/hardware/libinput.nix
+++ b/nixos/modules/services/x11/hardware/libinput.nix
@@ -219,7 +219,6 @@ in {
         Section "InputClass"
           Identifier "libinputConfiguration"
           MatchDriver "libinput"
-          MatchTag "Touchpad"
           ${optionalString (cfg.dev != null) ''MatchDevicePath "${cfg.dev}"''}
           Option "AccelProfile" "${cfg.accelProfile}"
           ${optionalString (cfg.accelSpeed != null) ''Option "AccelSpeed" "${cfg.accelSpeed}"''}
