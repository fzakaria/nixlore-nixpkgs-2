From: =?utf-8?q?Ma=C3=ABlys_Bras_de_fer?= <mae.bdf@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/waybar: use upstream service file
Date: Mon, 10 Jul 2023 23:02:39 +0000
Message-ID: <242728.patch.ba0f895f6605@nixpkgs.nixlore.dev>
In-Reply-To: <242728@nixpkgs.nixlore.dev>
References: <242728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242728/commits/ba0f895f66050651848cefe93c58301535e45cd9
X-GitHub-Login: m-bdf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/wayland/waybar.nix | 8 ++------
 pkgs/by-name/wa/waybar/package.nix        | 6 +++++-
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/programs/wayland/waybar.nix b/nixos/modules/programs/wayland/waybar.nix
index ab811994be07..b1dec0849c48 100644
--- a/nixos/modules/programs/wayland/waybar.nix
+++ b/nixos/modules/programs/wayland/waybar.nix
@@ -11,12 +11,8 @@ in
 
   config = lib.mkIf cfg.enable {
     environment.systemPackages = [ cfg.package ];
-    systemd.user.services.waybar = {
-      description = "Waybar as systemd service";
-      wantedBy = [ "graphical-session.target" ];
-      partOf = [ "graphical-session.target" ];
-      script = "${cfg.package}/bin/waybar";
-    };
+    systemd.packages = [ cfg.package ];
+    systemd.user.services.waybar.wantedBy = [ "graphical-session.target" ];
   };
 
   meta.maintainers = [ lib.maintainers.FlorianFranzen ];
diff --git a/pkgs/by-name/wa/waybar/package.nix b/pkgs/by-name/wa/waybar/package.nix
index c92d04e5a982..89b3b3c89f24 100644
--- a/pkgs/by-name/wa/waybar/package.nix
+++ b/pkgs/by-name/wa/waybar/package.nix
@@ -37,6 +37,7 @@
   sndio,
   spdlog,
   sway,
+  systemd,
   udev,
   upower,
   wayland,
@@ -120,6 +121,7 @@ stdenv.mkDerivation (finalAttrs: {
       libsigcxx
       libxkbcommon
       spdlog
+      systemd
       wayland
     ]
     ++ lib.optionals cavaSupport [
@@ -166,13 +168,15 @@ stdenv.mkDerivation (finalAttrs: {
       "pulseaudio" = pulseSupport;
       "rfkill" = rfkillSupport;
       "sndio" = sndioSupport;
-      "systemd" = false;
+      "systemd" = true;
       "tests" = runTests;
       "upower_glib" = upowerSupport;
       "wireplumber" = wireplumberSupport;
     })
     ++ lib.optional experimentalPatches (lib.mesonBool "experimental" true);
 
+  PKG_CONFIG_SYSTEMD_SYSTEMDUSERUNITDIR = "${placeholder "out"}/lib/systemd/user";
+
   postPatch = ''
     substituteInPlace include/util/command.hpp \
       --replace-fail /bin/sh ${lib.getExe' bash "sh"}
