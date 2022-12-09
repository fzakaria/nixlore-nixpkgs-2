From: "Evils" <evils.devils@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] esphome: pass through platformio
Date: Fri, 09 Dec 2022 06:45:31 +0000
Message-ID: <205250.patch.4816483d8b31@nixpkgs.nixlore.dev>
In-Reply-To: <205250@nixpkgs.nixlore.dev>
References: <205250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205250/commits/4816483d8b31466808b34225d77b2c08d8a28607
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as it uses pio underneath, and pio may suggest `pio system prune`
  i think esphome clean <project.yaml> only removes the project's junk
---
 pkgs/tools/misc/esphome/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/misc/esphome/default.nix b/pkgs/tools/misc/esphome/default.nix
index 94f2ec3ed402..999ae629f78b 100644
--- a/pkgs/tools/misc/esphome/default.nix
+++ b/pkgs/tools/misc/esphome/default.nix
@@ -52,6 +52,7 @@ with python.pkgs; buildPythonApplication rec {
     kconfiglib
     paho-mqtt
     pillow
+    platformio
     protobuf
     pyserial
     pyyaml
