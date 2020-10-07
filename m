From: "pacien" <pacien.trangirard@pacien.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] i3status-rust: parameterise optional features (pulseaudio, notmuch)
Date: Wed, 07 Oct 2020 18:38:34 +0000
Message-ID: <99973.patch.91c93accfb44@nixpkgs.nixlore.dev>
In-Reply-To: <99973@nixpkgs.nixlore.dev>
References: <99973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99973/commits/91c93accfb44f982cc7ca93aa422550370233203
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/i3/status-rust.nix        | 23 ++++++++++++++++---
 1 file changed, 20 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/window-managers/i3/status-rust.nix b/pkgs/applications/window-managers/i3/status-rust.nix
index 8bd3d581434e..6bb01ece0310 100644
--- a/pkgs/applications/window-managers/i3/status-rust.nix
+++ b/pkgs/applications/window-managers/i3/status-rust.nix
@@ -1,4 +1,11 @@
-{ stdenv, rustPlatform, fetchFromGitHub, pkgconfig, dbus, libpulseaudio }:
+{ lib, rustPlatform, fetchFromGitHub, pkgconfig, dbus
+, withPulseaudio ? true, libpulseaudio ? null
+, withNotmuch ? false, notmuch ? null }:
+
+assert withPulseaudio -> libpulseaudio != null;
+assert withNotmuch -> notmuch != null;
+
+with lib;
 
 rustPlatform.buildRustPackage rec {
   pname = "i3status-rust";
@@ -13,14 +20,24 @@ rustPlatform.buildRustPackage rec {
 
   cargoSha256 = "0jmmxld4rsjj6p5nazi3d8j1hh7r34q6kyfqq4wv0sjc77gcpaxd";
 
+  cargoBuildFlags = [
+    "--no-default-features"
+    "--features" (escapeShellArg (concatStringsSep " " (
+      optional withPulseaudio "pulseaudio" ++
+      optional withNotmuch "notmuch"
+    )))
+  ];
+
   nativeBuildInputs = [ pkgconfig ];
 
-  buildInputs = [ dbus libpulseaudio ];
+  buildInputs = [ dbus ]
+    ++ optional withPulseaudio libpulseaudio
+    ++ optional withNotmuch notmuch;
 
   # Currently no tests are implemented, so we avoid building the package twice
   doCheck = false;
 
-  meta = with stdenv.lib; {
+  meta = {
     description = "Very resource-friendly and feature-rich replacement for i3status";
     homepage = "https://github.com/greshake/i3status-rust";
     license = licenses.gpl3;
