From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] networkmanager: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 20:38:27 +0000
Message-ID: <602013.patch.124306c398be@nixpkgs.nixlore.dev>
In-Reply-To: <602013@nixpkgs.nixlore.dev>
References: <602013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602013/commits/124306c398be4484c9bfea780b54a57c5be0d320
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/networkmanager/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ne/networkmanager/package.nix b/pkgs/by-name/ne/networkmanager/package.nix
index 2d778e0efd5d..a6ca51bc9493 100644
--- a/pkgs/by-name/ne/networkmanager/package.nix
+++ b/pkgs/by-name/ne/networkmanager/package.nix
@@ -24,6 +24,7 @@
 
   # libs
   audit,
+  bashNonInteractive,
   curl,
   dbus,
   gnutls,
@@ -178,6 +179,9 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     bpftools
     clang
@@ -206,6 +210,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     audit
+    bashNonInteractive # Shebangs of nm-initrd-generator.sh and 90-nm-cloud-setup.sh
     bluez5
     curl
     dbus # used to get directory paths with pkg-config during configuration
