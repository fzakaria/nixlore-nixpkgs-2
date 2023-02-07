From: "Jake Waksbaum" <jake.waksbaum@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] Add meta
Date: Tue, 07 Feb 2023 17:08:12 +0000
Message-ID: <215158.patch.eabb4cd19af2@nixpkgs.nixlore.dev>
In-Reply-To: <215158@nixpkgs.nixlore.dev>
References: <215158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215158/commits/eabb4cd19af2724fca3bfd2b272e7f91223cc8e4
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/opensmalltalk-vm/build-vm.nix   | 35 +++++++++++++++++--
 1 file changed, 32 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/opensmalltalk-vm/build-vm.nix b/pkgs/development/compilers/opensmalltalk-vm/build-vm.nix
index d1d6d3af2250..96aba42d3984 100644
--- a/pkgs/development/compilers/opensmalltalk-vm/build-vm.nix
+++ b/pkgs/development/compilers/opensmalltalk-vm/build-vm.nix
@@ -1,6 +1,20 @@
-{ lib , stdenv , fetchFromGitHub , fetchurl
-, alsa-lib , coreutils , file , freetype , gnugrep , libpulseaudio
-, libtool , libuuid , openssl , pango , pkg-config , xorg,
+{ lib
+, stdenv
+, fetchFromGitHub
+, fetchurl
+, alsa-lib
+, coreutils
+, file
+, freetype
+, gnugrep
+, libpulseaudio
+, libtool
+, libuuid
+, openssl
+, pango
+, pkg-config
+, xorg
+,
 }:
 let
   owner = "OpenSmalltalk";
@@ -96,4 +110,19 @@ stdenv.mkDerivation {
       ln -s "$BIN" "$f"
     done
   '';
+
+  meta =
+    let
+      platform =
+        if platformDir == "linux64ARMv8" then "aarch64-linux"
+        else if platformDir == "linux64x64" then "x86_64-linux"
+        else throw "unexpected platformDir in meta.platform";
+    in
+    {
+      description = "The cross-platform virtual machine for Squeak, Pharo, Cuis, and Newspeak.";
+      homepage = "https://opensmalltalk.org/";
+      license = with lib.licenses; [ mit ];
+      maintainers = with lib.maintainers; [ jbaum98 ];
+      platforms = [ platform ];
+    };
 }
