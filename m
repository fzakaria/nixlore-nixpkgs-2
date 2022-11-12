From: "Lorenz Brun" <lorenz@brun.one>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome.gnome-software: fix hardcoded flatpak path in launchers
Date: Sat, 12 Nov 2022 15:26:20 +0000
Message-ID: <200873.patch.830f62d09c7b@nixpkgs.nixlore.dev>
In-Reply-To: <200873@nixpkgs.nixlore.dev>
References: <200873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200873/commits/830f62d09c7b1812643365e387a6686daaf4b698
X-GitHub-Login: lorenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By default Flatpaks installed through gnome-software have the full Nix store
path hardcoded into the launcher/desktop file. After that version of Flatpak
has been garbage-collected they stop working.

The same fix is already applied to the flatpak binary itself.

Fixes #156664
---
 pkgs/desktops/gnome/core/gnome-software/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/desktops/gnome/core/gnome-software/default.nix b/pkgs/desktops/gnome/core/gnome-software/default.nix
index e971d5ce9293..808cde3f7808 100644
--- a/pkgs/desktops/gnome/core/gnome-software/default.nix
+++ b/pkgs/desktops/gnome/core/gnome-software/default.nix
@@ -108,6 +108,16 @@ stdenv.mkDerivation rec {
     "-Dfwupd=false"
   ];
 
+  preFixup = ''
+    gappsWrapperArgs+=(
+      # By default Flatpaks installed through gnome-software have the full Nix
+      # store path hardcoded into the launcher/desktop file. After that version
+      # of Flatpak has been garbage-collected they stop working.
+      # The same fix is already applied to the flatpak binary itself.
+      --set FLATPAK_BINARY flatpak
+    )
+  '';
+
   passthru = {
     updateScript = gnome.updateScript {
       packageName = pname;
