From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/54] gnome3.mutter: depend on wayland-scanner
Date: Mon, 06 Feb 2023 10:16:00 +0000
Message-ID: <214906.patch.b29d12cf4c0b@nixpkgs.nixlore.dev>
In-Reply-To: <214906@nixpkgs.nixlore.dev>
References: <214906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214906/commits/b29d12cf4c0b2a16a337397d351810853a48024d
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise, wayland-scanner would be picked up from the wayland in
buildInputs, which isn't cross-friendly and will stop working when we
split wayland-scanner into a separate package.
---
 pkgs/desktops/gnome/core/mutter/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/desktops/gnome/core/mutter/default.nix b/pkgs/desktops/gnome/core/mutter/default.nix
index 8ba330623891..78b21f4d215f 100644
--- a/pkgs/desktops/gnome/core/mutter/default.nix
+++ b/pkgs/desktops/gnome/core/mutter/default.nix
@@ -53,6 +53,7 @@
 , gnome-settings-daemon
 , xorgserver
 , python3
+, wayland-scanner
 , wrapGAppsHook4
 , gi-docgen
 , sysprof
@@ -103,6 +104,7 @@ stdenv.mkDerivation (finalAttrs: {
     xvfb-run
     pkg-config
     python3
+    wayland-scanner
     wrapGAppsHook4
     gi-docgen
     xorgserver
