From: "Maxime Brunet" <max@brnt.mx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blueman: enable polkit by default
Date: Mon, 07 Dec 2026 00:31:05 +0000
Message-ID: <598522.patch.94dc2c940727@nixpkgs.nixlore.dev>
In-Reply-To: <598522@nixpkgs.nixlore.dev>
References: <598522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598522/commits/94dc2c940727dfc6eaf2c2d8007ff105f675a17d
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (DeepSeek V4.1 Flash 1017)
---
 doc/release-notes/rl-2705.section.md              |  2 ++
 nixos/doc/manual/release-notes/rl-2705.section.md |  2 ++
 nixos/modules/services/desktops/blueman.nix       | 10 +++++++---
 pkgs/by-name/bl/blueman/package.nix               |  6 +++++-
 4 files changed, 16 insertions(+), 4 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index bb757c7658de..24e67ecfb13a 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -48,6 +48,8 @@
 - `buildDartApplication` and `buildFlutterApplication` now enable `strictDeps` and `structuredAttrs` by default.
   The `extraWrapProgramArgs` argument now expects a list rather than a string.
 
+- `blueman` is now built with polkit support by default. The mechanism actions that use polkit now require a running polkit service. Build with `blueman.override { withPolkit = false; }` to disable polkit support.
+
 - `hpx` has been updated from 1.11.0 to 2.0.0. C++20 is now required, `tag_invoke` customization has been removed, and HPX's senders/receivers implementation has been replaced by [stdexec](https://github.com/NVIDIA/stdexec). See the [upstream release notes](https://docs.hpx.dev/latest/html/releases/whats_new_2_0_0.html).
 
 - `egglog` has been updated from 0.4.0 to 3.0.0, with breaking language changes. See the [upstream changelog](https://github.com/egraphs-good/egglog/blob/v3.0.0/CHANGELOG.md).
diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index f32619527df7..e814246e1253 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -48,6 +48,8 @@
 
 - The `services.tayga` module was reworked to use an RFC 42 style [](#opt-services.tayga.settings) option that maps directly to {manpage}`tayga.conf(5)`. Several options moved into it, e.g. `services.tayga.ipv4.address` is now `services.tayga.settings.ipv4-addr`. The old option names still work but emit a warning.
 
+- The `blueman` package is now built with polkit support by default, and `services.blueman` enables `security.polkit.enable` by default. To use Blueman without polkit, set `services.blueman.package = pkgs.blueman.override { withPolkit = false; };` and disable `security.polkit.enable`.
+
 - `limine-install-ng`, a Rust rewrite of the Limine bootloader installer, is available for testing. It removes Python from the installer closure and can be enabled with {option}`boot.loader.limine.enableNg`. Unlike the Python installer, it fails the installation when `limine bios-install`, `limine enroll-config` or `sbctl` fail instead of ignoring the error. The Python installer is deprecated and is planned to be replaced by `limine-install-ng` in a future release, so please report any issues.
 
 - `services.hister` was renamed to `services.nogon`, existing data at `/var/lib/hister` should continue working till nixos 27.11.
diff --git a/nixos/modules/services/desktops/blueman.nix b/nixos/modules/services/desktops/blueman.nix
index 2b92d226dfa4..e13f544897c3 100644
--- a/nixos/modules/services/desktops/blueman.nix
+++ b/nixos/modules/services/desktops/blueman.nix
@@ -13,16 +13,20 @@ in
   options = {
     services.blueman = {
       enable = lib.mkEnableOption "blueman, a bluetooth manager";
+
+      package = lib.mkPackageOption pkgs "blueman" { };
     };
   };
 
   ###### implementation
   config = lib.mkIf cfg.enable {
 
-    environment.systemPackages = [ pkgs.blueman ];
+    environment.systemPackages = [ cfg.package ];
+
+    services.dbus.packages = [ cfg.package ];
 
-    services.dbus.packages = [ pkgs.blueman ];
+    systemd.packages = [ cfg.package ];
 
-    systemd.packages = [ pkgs.blueman ];
+    security.polkit.enable = lib.mkDefault true;
   };
 }
diff --git a/pkgs/by-name/bl/blueman/package.nix b/pkgs/by-name/bl/blueman/package.nix
index 98d28b44f499..46e78bdd5898 100644
--- a/pkgs/by-name/bl/blueman/package.nix
+++ b/pkgs/by-name/bl/blueman/package.nix
@@ -17,9 +17,11 @@
   wrapGAppsHook3,
   gobject-introspection,
   networkmanager,
+  procps,
   withPulseAudio ? stdenv.hostPlatform.isLinux,
   libpulseaudio,
-  procps,
+  withPolkit ? true,
+  polkit,
 }:
 
 let
@@ -54,6 +56,7 @@ stdenv.mkDerivation rec {
     procps
   ]
   ++ pythonPath
+  ++ lib.optional withPolkit polkit
   ++ lib.optional withPulseAudio libpulseaudio;
 
   postPatch = ''
@@ -81,6 +84,7 @@ stdenv.mkDerivation rec {
     # Don't check for runtime dependency `ip` during the configure
     "--disable-runtime-deps-check"
     (lib.enableFeature withPulseAudio "pulseaudio")
+    (lib.enableFeature withPolkit "polkit")
   ];
 
   dontWrapGApps = true;
