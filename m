From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] profiles/all-hardware.nix: Add vc4 for broadcom hardware
Date: Tue, 04 May 2021 17:30:08 +0000
Message-ID: <121720.patch.cb9b46a3cdcb@nixpkgs.nixlore.dev>
In-Reply-To: <121720@nixpkgs.nixlore.dev>
References: <121720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121720/commits/cb9b46a3cdcbb4c82c582441f213259ce5399b15
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Namely, early KMS on raspberry pi
---
 nixos/modules/profiles/all-hardware.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/profiles/all-hardware.nix b/nixos/modules/profiles/all-hardware.nix
index c185acc5a0fc..c7a13974a516 100644
--- a/nixos/modules/profiles/all-hardware.nix
+++ b/nixos/modules/profiles/all-hardware.nix
@@ -67,6 +67,10 @@ in
 
       # PWM for the backlight
       "pwm-sun4i"
+
+      # Broadcom
+
+      "vc4"
     ] ++ lib.optionals pkgs.stdenv.isAarch64 [
       # Most of the following falls into two categories:
       #  - early KMS / early display
