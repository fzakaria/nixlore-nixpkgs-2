From: "Astro" <astro@spaceboyz.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/openwebrx: add codec2, js8call
Date: Sun, 03 Jul 2022 19:12:43 +0000
Message-ID: <180039.patch.242090860a2d@nixpkgs.nixlore.dev>
In-Reply-To: <180039@nixpkgs.nixlore.dev>
References: <180039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180039/commits/242090860a2d2f9d665d5b1629402996c12af4b1
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/openwebrx.nix | 2 ++
 pkgs/development/libraries/codec2/default.nix | 5 +++++
 2 files changed, 7 insertions(+)

diff --git a/nixos/modules/services/web-apps/openwebrx.nix b/nixos/modules/services/web-apps/openwebrx.nix
index c530a07610f9..751884e5811a 100644
--- a/nixos/modules/services/web-apps/openwebrx.nix
+++ b/nixos/modules/services/web-apps/openwebrx.nix
@@ -20,6 +20,8 @@ in
       path = with pkgs; [
         csdr
         digiham
+        codec2
+        js8call
         alsaUtils
         netcat
       ];
diff --git a/pkgs/development/libraries/codec2/default.nix b/pkgs/development/libraries/codec2/default.nix
index 7d271e16f240..b921cb2bbba8 100644
--- a/pkgs/development/libraries/codec2/default.nix
+++ b/pkgs/development/libraries/codec2/default.nix
@@ -13,6 +13,11 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake ];
 
+  # Install a binary that is used by openwebrx
+  postInstall = ''
+    install -Dm0755 src/freedv_rx $out/bin/
+  '';
+
   # Swap keyword order to satisfy SWIG parser
   postFixup = ''
     sed -r -i 's/(\<_Complex)(\s+)(float|double)/\3\2\1/' $out/include/$pname/freedv_api.h
