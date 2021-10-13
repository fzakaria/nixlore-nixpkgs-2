From: "Piper McCorkle" <contact@piperswe.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/all-hardware: move sunxi modules to aarch32
Date: Wed, 13 Oct 2021 00:57:27 +0000
Message-ID: <141432.patch.0ed3571b8ef4@nixpkgs.nixlore.dev>
In-Reply-To: <141432@nixpkgs.nixlore.dev>
References: <141432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141432/commits/0ed3571b8ef462167ae4d61e11e54d608924ce60
X-GitHub-Login: piperswe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The sunxi modules are only compatible with ARMv5-ARMv7, which are aarch32. This prevents NixOS with all-hardware (e.g. sd-image-aarch64) from building on aarch64, since it's trying to require those non-existent modules.
---
 nixos/modules/profiles/all-hardware.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/profiles/all-hardware.nix b/nixos/modules/profiles/all-hardware.nix
index 797fcddb8c90..cc8f43158e04 100644
--- a/nixos/modules/profiles/all-hardware.nix
+++ b/nixos/modules/profiles/all-hardware.nix
@@ -62,6 +62,10 @@ in
       # Allows using framebuffer configured by the initial boot firmware
       "simplefb"
 
+      # Broadcom
+
+      "vc4"
+    ] ++ lib.optionals pkgs.stdenv.isAarch32 [
       # Allwinner support
 
       # Required for early KMS
@@ -70,10 +74,6 @@ in
 
       # PWM for the backlight
       "pwm-sun4i"
-
-      # Broadcom
-
-      "vc4"
     ] ++ lib.optionals pkgs.stdenv.isAarch64 [
       # Most of the following falls into two categories:
       #  - early KMS / early display
