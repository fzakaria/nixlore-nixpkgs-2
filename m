From: "TarCV" <tarcv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] mullvad.openvpn-mullvad: Update configureFlags to match the flags from mullvadvpn-app-binaries on Linux too
Date: Fri, 21 Jul 2023 09:39:00 +0000
Message-ID: <244642.patch.0fb2855387c3@nixpkgs.nixlore.dev>
In-Reply-To: <244642@nixpkgs.nixlore.dev>
References: <244642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244642/commits/0fb2855387c3dc623d2fd258fc5017c75116c468
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6957eb64cd01ac8524efc07beb2e11526b0403c1)
---
 .../networking/mullvad/openvpn.nix            | 23 ++++++++++++-------
 1 file changed, 15 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/networking/mullvad/openvpn.nix b/pkgs/applications/networking/mullvad/openvpn.nix
index 3d290d49ec8c..ad3317280169 100644
--- a/pkgs/applications/networking/mullvad/openvpn.nix
+++ b/pkgs/applications/networking/mullvad/openvpn.nix
@@ -1,13 +1,17 @@
 { lib
+, stdenv
 , openvpn
 , fetchpatch
 , fetchurl
 , iproute2
+, libnl
 , autoreconfHook
+, pkg-config
 }:
 
 openvpn.overrideAttrs (oldAttrs:
   let
+    inherit (lib) optional;
     fetchMullvadPatch = { commit, sha256 }: fetchpatch {
       url = "https://github.com/mullvad/openvpn/commit/${commit}.patch";
       inherit sha256;
@@ -24,13 +28,15 @@ openvpn.overrideAttrs (oldAttrs:
 
     nativeBuildInputs = oldAttrs.nativeBuildInputs or [ ] ++ [
       autoreconfHook
+      pkg-config
     ];
 
-    buildInputs = oldAttrs.buildInputs or [ ] ++ [
-       iproute2
-    ];
+    buildInputs = oldAttrs.buildInputs or [ ]
+       ++ optional stdenv.isLinux [ libnl.dev ];
+
+    configureFlags = [
+      # Assignement instead of appending to make sure to use exactly the flags required by mullvad
 
-    configureFlags = oldAttrs.configureFlags  or [ ] ++ [
       # Flags are based on https://github.com/mullvad/mullvadvpn-app-binaries/blob/main/Makefile#L17
       "--enable-static"
       "--disable-shared"
@@ -46,10 +52,11 @@ openvpn.overrideAttrs (oldAttrs:
       "--disable-lzo"
       "--disable-lz4"
       "--enable-comp-stub"
-
-      # TODO: Use '--enable-dco --disable-iproute2' on Linux, see https://github.com/mullvad/mullvadvpn-app-binaries/blob/main/Makefile#L35
-      "--enable-iproute2"
-      "IPROUTE=${iproute2}/sbin/ip"
+    ]
+    ++ optional stdenv.isLinux [
+      # Flags are based on https://github.com/mullvad/mullvadvpn-app-binaries/blob/main/Makefile#L35
+      "--enable-dco" # requires libnl
+      "--disable-iproute2"
     ];
 
     patches = oldAttrs.patches or [ ] ++ [
