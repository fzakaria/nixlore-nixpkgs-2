From: "Thomas Tuegel" <ttuegel@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Merge pull request #108128 from ttuegel/plasma-sync-qt-version
Date: Sat, 02 Jan 2021 11:51:46 +0000
Message-ID: <108217.patch.c53ed46ddbf1@nixpkgs.nixlore.dev>
In-Reply-To: <108217@nixpkgs.nixlore.dev>
References: <108217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108217/commits/c53ed46ddbf14d9d4bcc36819a4d53479bd10235
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixos/plasma5: synchronize Qt version with all-packages.nix

(cherry picked from commit f69c648da4a980d87c4f7d3b4935a85238edbb39)
---
 nixos/modules/services/x11/desktop-managers/plasma5.nix | 3 +--
 pkgs/top-level/all-packages.nix                         | 2 ++
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/x11/desktop-managers/plasma5.nix b/nixos/modules/services/x11/desktop-managers/plasma5.nix
index ae2648d389db..b4569a32754f 100644
--- a/nixos/modules/services/x11/desktop-managers/plasma5.nix
+++ b/nixos/modules/services/x11/desktop-managers/plasma5.nix
@@ -8,8 +8,7 @@ let
   cfg = xcfg.desktopManager.plasma5;
 
   inherit (pkgs) kdeApplications kdeFrameworks plasma5;
-  libsForQt5 = pkgs.libsForQt512;
-  qt5 = pkgs.qt512;
+  inherit (pkgs) qt5 libsForQt5;
   inherit (pkgs) writeText;
 
   pulseaudio = config.hardware.pulseaudio;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ab544a098155..4043b95761a0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25607,6 +25607,8 @@ in
     let
       mkPlasma5 = import ../desktops/plasma-5;
       attrs = {
+        # ATTN: The Qt version used in the NixOS Plasma module must be updated
+        # whenever this changes!
         inherit libsForQt5;
         inherit lib fetchurl;
         gconf = gnome2.GConf;
