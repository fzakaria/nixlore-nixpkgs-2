From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eww: fix darwin build
Date: Sat, 30 Oct 2021 17:07:48 +0000
Message-ID: <143868.patch.403f24ec3e76@nixpkgs.nixlore.dev>
In-Reply-To: <143868@nixpkgs.nixlore.dev>
References: <143868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143868/commits/403f24ec3e763c88be9dde782fc50289d13da840
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/eww/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/window-managers/eww/default.nix b/pkgs/applications/window-managers/eww/default.nix
index 08160690dcbc..528a3c86ebbe 100644
--- a/pkgs/applications/window-managers/eww/default.nix
+++ b/pkgs/applications/window-managers/eww/default.nix
@@ -5,6 +5,7 @@
 , gtk3
 , withWayland ? false
 , gtk-layer-shell
+, stdenv
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -24,10 +25,9 @@ rustPlatform.buildRustPackage rec {
 
   buildInputs = [ gtk3 ] ++ lib.optional withWayland gtk-layer-shell;
 
-  cargoBuildFlags = [ "--bin" "eww" ] ++ lib.optionals withWayland [
-    "--no-default-features"
-    "--features=wayland"
-  ];
+  cargoBuildFlags = [ "--bin" "eww" ]
+    ++ lib.optional (stdenv.isDarwin || withWayland) "--no-default-features"
+    ++ lib.optional withWayland "--features=wayland";
 
   cargoTestFlags = cargoBuildFlags;
 
