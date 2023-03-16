From: "Maxime Brunet" <max@brnt.mx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waybar: package mediaplayer module separately
Date: Thu, 16 Mar 2023 00:57:18 +0000
Message-ID: <221407.patch.4bc764890d26@nixpkgs.nixlore.dev>
In-Reply-To: <221407@nixpkgs.nixlore.dev>
References: <221407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221407/commits/4bc764890d260b9d3b72c8233a3fd5ecf3be1504
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2305.section.md   |  2 +
 .../misc/waybar/custom-modules.nix            | 52 +++++++++++++++++++
 pkgs/applications/misc/waybar/default.nix     | 17 +-----
 pkgs/top-level/all-packages.nix               |  1 +
 4 files changed, 56 insertions(+), 16 deletions(-)
 create mode 100644 pkgs/applications/misc/waybar/custom-modules.nix

diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
index c0cf047e8c44..b65266652207 100644
--- a/nixos/doc/manual/release-notes/rl-2305.section.md
+++ b/nixos/doc/manual/release-notes/rl-2305.section.md
@@ -140,6 +140,8 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 - Nebula now runs as a system user and group created for each nebula network, using the `CAP_NET_ADMIN` ambient capability on launch rather than starting as root. Ensure that any files each Nebula instance needs to access are owned by the correct user and group, by default `nebula-${networkName}`.
 
+- The `withMediaPlayer` argument of the `waybar` package has been replaced by a dedicated `waybar-custom-modules.mediaplayer` package to avoid unnecessary re-complication. The executable is now named `waybar-mediaplayer` (without `.py` extension).
+
 - In `mastodon` it is now necessary to specify location of file with `PostgreSQL` database password. In `services.mastodon.database.passwordFile` parameter default value `/var/lib/mastodon/secrets/db-password` has been changed to `null`.
 
 - The `--target-host` and `--build-host` options of `nixos-rebuild` no longer treat the `localhost` value specially – to build on/deploy to local machine, omit the relevant flag.
diff --git a/pkgs/applications/misc/waybar/custom-modules.nix b/pkgs/applications/misc/waybar/custom-modules.nix
new file mode 100644
index 000000000000..fe29a6a6e84b
--- /dev/null
+++ b/pkgs/applications/misc/waybar/custom-modules.nix
@@ -0,0 +1,52 @@
+{ lib
+, stdenvNoCC
+, glib
+, gobject-introspection
+, playerctl
+, python3
+, waybar
+, wrapGAppsHook
+}:
+
+{
+  mediaplayer = stdenvNoCC.mkDerivation rec {
+    pname = "mediaplayer";
+    version = waybar.version;
+
+    src = waybar.src;
+
+    dontBuild = true;
+    dontConfigure = true;
+
+    strictDeps = true;
+    nativeBuildInputs = [ gobject-introspection wrapGAppsHook ];
+
+    propagatedBuildInputs = [
+      glib
+      playerctl
+      python3.pkgs.pygobject3
+    ];
+
+    installPhase = ''
+      mkdir -p $out/bin
+      cp $src/resources/custom_modules/mediaplayer.py $out/bin/waybar-mediaplayer
+
+      wrapProgram $out/bin/waybar-mediaplayer \
+        --prefix PYTHONPATH : "$PYTHONPATH:$out/${python3.sitePackages}"
+    '';
+
+    doInstallCheck = true;
+
+    installCheckPhase = ''
+      if $out/bin/waybar-mediaplayer --help >/dev/null; then
+        echo "waybar-mediaplayer --help passed"
+      fi
+    '';
+
+    meta = waybar.meta // {
+      description = "A media player module based on playerctl for Waybar";
+      homepage = "https://github.com/Alexays/Waybar/tree/${version}/resources/custom_modules";
+      platforms = lib.platforms.linux;
+    };
+  };
+}
diff --git a/pkgs/applications/misc/waybar/default.nix b/pkgs/applications/misc/waybar/default.nix
index d22c9a908816..7059c802365e 100644
--- a/pkgs/applications/misc/waybar/default.nix
+++ b/pkgs/applications/misc/waybar/default.nix
@@ -4,7 +4,6 @@
 , meson
 , pkg-config
 , ninja
-, wrapGAppsHook
 , wayland
 , wlroots
 , gtkmm3
@@ -31,7 +30,6 @@
 , udevSupport     ? true,  udev
 , upowerSupport   ? true,  upower
 , wireplumberSupport ? true, wireplumber
-, withMediaPlayer ? mprisSupport && false, glib, gobject-introspection, python3
 }:
 
 stdenv.mkDerivation rec {
@@ -46,13 +44,7 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [
-    meson ninja pkg-config scdoc wrapGAppsHook
-  ] ++ lib.optional withMediaPlayer gobject-introspection;
-
-  propagatedBuildInputs = lib.optionals withMediaPlayer [
-    glib
-    playerctl
-    python3.pkgs.pygobject3
+    meson ninja pkg-config scdoc
   ];
 
   strictDeps = false;
@@ -100,13 +92,6 @@ stdenv.mkDerivation rec {
     "-Dman-pages=enabled"
   ];
 
-  preFixup = lib.optionalString withMediaPlayer ''
-      cp $src/resources/custom_modules/mediaplayer.py $out/bin/waybar-mediaplayer.py
-
-      wrapProgram $out/bin/waybar-mediaplayer.py \
-        --prefix PYTHONPATH : "$PYTHONPATH:$out/${python3.sitePackages}"
-    '';
-
   meta = with lib; {
     changelog = "https://github.com/alexays/waybar/releases/tag/${version}";
     description = "Highly customizable Wayland bar for Sway and Wlroots based compositors";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1ce71032d5e7..be0244f28c9a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30680,6 +30680,7 @@ with pkgs;
   rootbar = callPackage ../applications/misc/rootbar { };
 
   waybar = callPackage ../applications/misc/waybar { };
+  waybar-custom-modules = recurseIntoAttrs (callPackages ../applications/misc/waybar/custom-modules.nix { });
 
   waylock = callPackage ../applications/misc/waylock {
     zig = zig_0_10;
