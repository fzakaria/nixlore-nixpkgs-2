From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] pipewire: 0.3.66 -> 0.3.67
Date: Thu, 09 Mar 2023 12:58:50 +0000
Message-ID: <220332.patch.b8ac3f9a93ca@nixpkgs.nixlore.dev>
In-Reply-To: <220332@nixpkgs.nixlore.dev>
References: <220332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220332/commits/b8ac3f9a93cac7a54aafc366f221b372dd59b463
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/desktops/pipewire/daemon/jack.conf.json  | 3 ++-
 pkgs/development/libraries/pipewire/default.nix               | 4 ++--
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/desktops/pipewire/daemon/jack.conf.json b/nixos/modules/services/desktops/pipewire/daemon/jack.conf.json
index f2e396dd28d7..3186e67f0cf1 100644
--- a/nixos/modules/services/desktops/pipewire/daemon/jack.conf.json
+++ b/nixos/modules/services/desktops/pipewire/daemon/jack.conf.json
@@ -54,8 +54,9 @@
       ],
       "actions": {
         "update-props": {
+          "node.always-process": false,
           "node.pause-on-idle": false,
-          "node.passive": true
+          "node.passive": "out"
         }
       }
     },
diff --git a/pkgs/development/libraries/pipewire/default.nix b/pkgs/development/libraries/pipewire/default.nix
index 6679085e2a79..db8dc38c4bdd 100644
--- a/pkgs/development/libraries/pipewire/default.nix
+++ b/pkgs/development/libraries/pipewire/default.nix
@@ -71,7 +71,7 @@ let
 
   self = stdenv.mkDerivation rec {
     pname = "pipewire";
-    version = "0.3.66";
+    version = "0.3.67";
 
     outputs = [
       "out"
@@ -89,7 +89,7 @@ let
       owner = "pipewire";
       repo = "pipewire";
       rev = version;
-      sha256 = "sha256-qx4mgNRhMdha+8ap+FhVfxpsHE9TcTx29uwQIHLyMHA=";
+      sha256 = "sha256-YM1WOv/SqaGnYevwoFxoOQhF6loFVx/fVPHQY3mpaH0=";
     };
 
     patches = [
