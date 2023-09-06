From: "Stefan Junker" <mail@stefanjunker.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] holochain-launcher: fix devtools and TLS
Date: Wed, 06 Sep 2023 19:00:03 +0000
Message-ID: <253685.patch.0f94ac780f0a@nixpkgs.nixlore.dev>
In-Reply-To: <253685@nixpkgs.nixlore.dev>
References: <253685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253685/commits/0f94ac780f0a72a92fa2b8d95cf78d8421cf52a2
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- setting XDG_DATA_DIRS fixes the devtools
- glib-networking fixes TLS
---
 pkgs/applications/misc/holochain-launcher/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/applications/misc/holochain-launcher/default.nix b/pkgs/applications/misc/holochain-launcher/default.nix
index fe099d06cd3c..6d9697914cbd 100644
--- a/pkgs/applications/misc/holochain-launcher/default.nix
+++ b/pkgs/applications/misc/holochain-launcher/default.nix
@@ -8,6 +8,8 @@
 , webkitgtk
 , libappindicator
 , wrapGAppsHook
+, shared-mime-info
+, glib-networking
 }:
 
 stdenv.mkDerivation rec {
@@ -30,6 +32,8 @@ stdenv.mkDerivation rec {
     openssl
     webkitgtk
     libappindicator
+
+    glib-networking
   ];
 
   unpackCmd = "dpkg-deb -x $curSrc source";
@@ -41,6 +45,11 @@ stdenv.mkDerivation rec {
 
   preFixup = ''
     patchelf --add-needed "libappindicator3.so" "$out/bin/holochain-launcher"
+
+    # without this the DevTools will just display an unparsed HTML file (see https://github.com/tauri-apps/tauri/issues/5711#issuecomment-1336409601)
+    gappsWrapperArgs+=(
+      --prefix XDG_DATA_DIRS : "${shared-mime-info}/share"
+    )
   '';
 
   meta = with lib; {
