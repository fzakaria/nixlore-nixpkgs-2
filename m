From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] fix startup dependency + cleanup
Date: Thu, 05 Aug 2021 20:21:50 +0000
Message-ID: <132819.patch.d8ad340b532b@nixpkgs.nixlore.dev>
In-Reply-To: <132819@nixpkgs.nixlore.dev>
References: <132819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132819/commits/d8ad340b532b3640517548f97ec44f634e80eab9
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/p2p/fragments/default.nix           | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/networking/p2p/fragments/default.nix b/pkgs/applications/networking/p2p/fragments/default.nix
index d6f9476b6b1a..b462460a3afd 100644
--- a/pkgs/applications/networking/p2p/fragments/default.nix
+++ b/pkgs/applications/networking/p2p/fragments/default.nix
@@ -20,10 +20,6 @@
 , python3
 , gtk3
 , libhandy
-, libutp
-, miniupnpc
-, dht
-, libnatpmp
 , sqlite
 , dbus
 , gtk4
@@ -32,6 +28,7 @@
 , cargo
 , gettext
 , rustc
+, transmission
 , hicolor-icon-theme
 , libtransmission
 , libb64
@@ -77,10 +74,6 @@ rustPlatform.buildRustPackage rec {
     libevent
     libgee
     libhandy
-    libutp
-    miniupnpc
-    dht
-    libnatpmp
     openssl
     zlib
     libtransmission
@@ -108,6 +101,11 @@ rustPlatform.buildRustPackage rec {
 
   dontUseCmakeConfigure = true;
 
+  postInstall = ''
+    wrapProgram $out/bin/fragments \
+        --set PATH ${lib.makeBinPath [ transmission ]}
+  '';
+
   meta = with lib; {
     description = "An easy to use BitTorrent client which follows the GNOME HIG and includes well thought-out features";
     homepage = https://gitlab.gnome.org/World/Fragments;
