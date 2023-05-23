From: "Gabriel Arazas" <foodogsquared@foodogsquared.one>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome-extension-manager: add Meson build flags
Date: Tue, 23 May 2023 10:53:41 +0000
Message-ID: <233596.patch.467bc9bee9ce@nixpkgs.nixlore.dev>
In-Reply-To: <233596@nixpkgs.nixlore.dev>
References: <233596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233596/commits/467bc9bee9ce72fd639788fa0c6a8f21ff4a6869
X-GitHub-Login: foo-dogsquared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The added flags are for more appropriate error messages.
---
 .../misc/gnome-extension-manager/default.nix             | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/applications/misc/gnome-extension-manager/default.nix b/pkgs/applications/misc/gnome-extension-manager/default.nix
index fd85333ba44d..4b9a5ec50f60 100644
--- a/pkgs/applications/misc/gnome-extension-manager/default.nix
+++ b/pkgs/applications/misc/gnome-extension-manager/default.nix
@@ -54,6 +54,15 @@ stdenv.mkDerivation rec {
     text-engine
   ];
 
+  mesonFlags = let
+    packageDistributor = lib.head meta.maintainers;
+  in [
+    (lib.mesonOption "package" "Nix")
+
+    # Just hope the name doesn't come with a space.
+    (lib.mesonOption "distributor" packageDistributor.github)
+  ];
+
   meta = with lib; {
     description = "Desktop app for managing GNOME shell extensions";
     homepage = "https://github.com/mjakeman/extension-manager";
