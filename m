From: "Adam Rizkalla" <adam@saronic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linux-wifi-hotspot: use upstream patch for deprecating TKIP
Date: Thu, 24 Aug 2023 16:20:36 +0000
Message-ID: <251191.patch.8df6374b0180@nixpkgs.nixlore.dev>
In-Reply-To: <251191@nixpkgs.nixlore.dev>
References: <251191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251191/commits/8df6374b01807bdb3d1a479ad4f8440d718db9de
X-GitHub-Login: ARizzo35
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/linux-wifi-hotspot/default.nix        | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/os-specific/linux/linux-wifi-hotspot/default.nix b/pkgs/os-specific/linux/linux-wifi-hotspot/default.nix
index d491eea46ecd1..83abb0accb15c 100644
--- a/pkgs/os-specific/linux/linux-wifi-hotspot/default.nix
+++ b/pkgs/os-specific/linux/linux-wifi-hotspot/default.nix
@@ -1,6 +1,7 @@
 { lib
 , stdenv
 , fetchFromGitHub
+, fetchpatch
 , which
 , pkg-config
 , glib
@@ -50,6 +51,15 @@ stdenv.mkDerivation rec {
 
   outputs = [ "out" ];
 
+  # Since TKIP is deprecated in hostapd, we need to modify create_ap to not use it
+  # See: https://github.com/NixOS/nixpkgs/commit/4bec3f204362fa22a0740c8a572ffef3b322596d
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/lakinduakash/linux-wifi-hotspot/commit/32fdb2bf2d3a34847270598682dec57cc3caf424.patch";
+      hash = "sha256-HUuJLOk7luQQ6xU5XKfGlV+YtLfYnFx2P6ZJF/1M7VE=";
+    })
+  ];
+
   postPatch = ''
     substituteInPlace ./src/scripts/Makefile \
       --replace "etc" "$out/etc"
@@ -61,13 +71,6 @@ stdenv.mkDerivation rec {
       --replace "/usr" "$out"
   '';
 
-  # Since TKIP is deprecated in hostapd, we need to modify create_ap to not use it
-  # See: https://github.com/NixOS/nixpkgs/commit/4bec3f204362fa22a0740c8a572ffef3b322596d
-  preBuild = ''
-    substituteInPlace ./src/scripts/create_ap \
-      --replace "wpa_pairwise=TKIP CCMP" "wpa_pairwise=CCMP"
-  '';
-
   makeFlags = [
     "PREFIX=${placeholder "out"}"
   ];
