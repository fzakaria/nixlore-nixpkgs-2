From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/15] nixos/home-assistant: add rpi_power component by default on arm
Date: Sat, 29 Jan 2022 00:29:43 +0000
Message-ID: <157213.patch.2f644fd3e6e0@nixpkgs.nixlore.dev>
In-Reply-To: <157213@nixpkgs.nixlore.dev>
References: <157213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157213/commits/2f644fd3e6e0e553b2a215b832128dcd2332f61c
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The rpi_power integration is part of the onboarding flow on Raspberry Pi
SBCs.
---
 nixos/modules/services/home-automation/home-assistant.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
index 15aea7de902d..802a98b7c7df 100644
--- a/nixos/modules/services/home-automation/home-assistant.nix
+++ b/nixos/modules/services/home-automation/home-assistant.nix
@@ -92,6 +92,10 @@ in {
         "default_config"
         "met"
         "esphome"
+      ] ++ optionals (pkgs.stdenv.hostPlatform.isAarch32 || pkgs.stdenv.hostPlatform.isAarch64) [
+        # Use the platform as an indicator that we might be running on a RaspberryPi and include
+        # relevant components
+        "rpi_power"
       ];
       example = literalExpression ''
         [
