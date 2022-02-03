From: "Suwon Park" <sepiabrown@naver.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] chrome-remote-desktop: fixed trailing space
Date: Thu, 03 Feb 2022 09:11:50 +0000
Message-ID: <157962.patch.a387e68b9441@nixpkgs.nixlore.dev>
In-Reply-To: <157962@nixpkgs.nixlore.dev>
References: <157962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157962/commits/a387e68b94415410d6ce1f14271219a36019bae5
X-GitHub-Login: sepiabrown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/chrome-remote-desktop.nix | 4 ++--
 .../networking/remote/chrome-remote-desktop/default.nix     | 6 ++++--
 2 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/networking/chrome-remote-desktop.nix b/nixos/modules/services/networking/chrome-remote-desktop.nix
index 2563e7cbe767..c59a0272c8d3 100644
--- a/nixos/modules/services/networking/chrome-remote-desktop.nix
+++ b/nixos/modules/services/networking/chrome-remote-desktop.nix
@@ -1,6 +1,6 @@
 { lib, config, options, pkgs, ... }:
 with lib;
-let 
+let
   cfg = config.services.chrome-remote-desktop;
 in {
   options.services.chrome-remote-desktop = {
@@ -54,7 +54,7 @@ in {
     systemd.packages = [
       pkgs.chrome-remote-desktop_final
     ];
-    
+
     # Reference : ${pkgs.chrome-remote-desktop}/lib/systemd/system/chrome-remote-desktop@.service
     systemd.services."chrome-remote-desktop@${cfg.user}" = {
       enable = true;
diff --git a/pkgs/applications/networking/remote/chrome-remote-desktop/default.nix b/pkgs/applications/networking/remote/chrome-remote-desktop/default.nix
index ad80f5abb4f5..0e60fc37e1ba 100644
--- a/pkgs/applications/networking/remote/chrome-remote-desktop/default.nix
+++ b/pkgs/applications/networking/remote/chrome-remote-desktop/default.nix
@@ -1,7 +1,9 @@
 { enableNewSession ? false, stdenv, pkgs, lib, config, fetchurl, fetchgit, dpkg, python3, glibc, glib, pam, nss
 , nspr, expat, gtk3, dconf, xorg, fontconfig, dbus_daemon, alsaLib, shadow, mesa, libdrm, libxkbcommon, wayland }:
 stdenv.mkDerivation rec {
-  name = "chrome-remote-desktop";
+  pname = "chrome-remote-desktop";
+  version = "unstable-2022-02-03";
+
   src = fetchurl {
     sha256 = "sha256-CNE3kvAj7Jp4cB5x2D/YUA1H9Ri397C6rxQBRmstz1c=";
     url = "https://dl.google.com/linux/direct/chrome-remote-desktop_current_amd64.deb";
@@ -24,7 +26,7 @@ stdenv.mkDerivation rec {
   replacePrefix = "/opt/google/chrome-remote-desktop";
   replaceTarget = "/run/current-system/sw/bin/./././";
 
-  patchPhase = 
+  patchPhase =
   ''
     sed \
     -e '/^.*sudo_command =/ s/"gksudo .*"/"pkexec"/' \
