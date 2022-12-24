From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libshumate: Fix test after gtk4 4.8.3 bump
Date: Sat, 24 Dec 2022 11:22:30 +0000
Message-ID: <207546.patch.ead87baa84f0@nixpkgs.nixlore.dev>
In-Reply-To: <207546@nixpkgs.nixlore.dev>
References: <207546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207546/commits/ead87baa84f0b5c2ee8e7095208bd861073dea74
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GTK will crash during tests, likely due to refactored A11Y bus connection:

(/build/source/build/tests/marker-layer:1261): Gtk-WARNING **: 17:18:22.907: Unable to acquire session bus: Cannot spawn a message bus without a machine-id: Unable to load /nix/store/61qy7d70070djqcg135l22v18a5py758-glib-2.74.3/var/lib/dbus/machine-id or /etc/machine-id: Failed to open file “/nix/store/61qy7d70070djqcg135l22v18a5py758-glib-2.74.3/var/lib/dbus/machine-id”: No such file or directory
---
 pkgs/development/libraries/libshumate/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libshumate/default.nix b/pkgs/development/libraries/libshumate/default.nix
index 2d7e6c5fb7a2..4164ef4a46f8 100644
--- a/pkgs/development/libraries/libshumate/default.nix
+++ b/pkgs/development/libraries/libshumate/default.nix
@@ -61,7 +61,10 @@ stdenv.mkDerivation rec {
   checkPhase = ''
     runHook preCheck
 
-    HOME=$TMPDIR xvfb-run meson test --print-errorlogs
+    env \
+      HOME="$TMPDIR" \
+      GTK_A11Y=none \
+      xvfb-run meson test --print-errorlogs
 
     runHook postCheck
   '';
