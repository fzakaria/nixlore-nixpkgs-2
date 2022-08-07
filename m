From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] netease-cloud-music-gtk: fix darwin build
Date: Sun, 07 Aug 2022 03:05:39 +0000
Message-ID: <185504.patch.272ac2866315@nixpkgs.nixlore.dev>
In-Reply-To: <185504@nixpkgs.nixlore.dev>
References: <185504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185504/commits/272ac2866315080e2a11648b18a39c3e4ee8959f
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/audio/netease-cloud-music-gtk/default.nix | 7 ++++++-
 pkgs/top-level/all-packages.nix                            | 4 +++-
 2 files changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/netease-cloud-music-gtk/default.nix b/pkgs/applications/audio/netease-cloud-music-gtk/default.nix
index 9fa1f76aec6e..b854ebb8ce8d 100644
--- a/pkgs/applications/audio/netease-cloud-music-gtk/default.nix
+++ b/pkgs/applications/audio/netease-cloud-music-gtk/default.nix
@@ -15,6 +15,8 @@
 , dbus
 , libadwaita
 , gst_all_1
+, Foundation
+, SystemConfiguration
 }:
 
 stdenv.mkDerivation rec {
@@ -61,7 +63,10 @@ stdenv.mkDerivation rec {
     gst-plugins-good
     gst-plugins-bad
     gst-plugins-ugly
-  ]);
+  ]) ++ lib.optionals stdenv.isDarwin [
+    Foundation
+    SystemConfiguration
+  ];
 
   meta = with lib; {
     description = "A Rust + GTK based netease cloud music player";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6e2c1fd01cc6..469d4704b665 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25302,7 +25302,9 @@ with pkgs;
 
   netease-music-tui = callPackage ../applications/audio/netease-music-tui { };
 
-  netease-cloud-music-gtk = callPackage ../applications/audio/netease-cloud-music-gtk { };
+  netease-cloud-music-gtk = callPackage ../applications/audio/netease-cloud-music-gtk {
+    inherit (darwin.apple_sdk.frameworks) Foundation SystemConfiguration;
+  };
 
   nordic = callPackage ../data/themes/nordic { };
 
