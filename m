From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bluez: add musl patches
Date: Sun, 17 Oct 2021 11:00:37 +0000
Message-ID: <141973.patch.1b8f4c03cfc3@nixpkgs.nixlore.dev>
In-Reply-To: <141973@nixpkgs.nixlore.dev>
References: <141973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141973/commits/1b8f4c03cfc32cce4daa1b835532a77ea04d1310
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/bluez/default.nix | 35 ++++++++++++++++--------
 1 file changed, 24 insertions(+), 11 deletions(-)

diff --git a/pkgs/os-specific/linux/bluez/default.nix b/pkgs/os-specific/linux/bluez/default.nix
index 3d345e68f3c3..32cb5b72b8bf 100644
--- a/pkgs/os-specific/linux/bluez/default.nix
+++ b/pkgs/os-specific/linux/bluez/default.nix
@@ -1,6 +1,7 @@
 { stdenv
 , lib
 , fetchurl
+, fetchpatch
 , alsa-lib
 , dbus
 , ell
@@ -28,6 +29,29 @@ in stdenv.mkDerivation rec {
     sha256 = "sha256-g6/WxSF5VUv+q7y1OP7C62vpCorDxAhxtJ162LScQjs=";
   };
 
+  patches = [
+    # fixes pkgsMusl.bluez build
+    (fetchpatch {
+      url = "https://git.alpinelinux.org/aports/plain/main/bluez/fix-musl.patch?id=dd7670b95f04c6dda707e3e0e9ced86cf2797e1c";
+      sha256 = "1zx1qy637d7nm87r3xb5snwlq7ajpdw5abbnwr0rnn4fvbz90xxs";
+    })
+    (fetchpatch {
+      url = "https://git.alpinelinux.org/aports/plain/main/bluez/musl.patch?id=dd7670b95f04c6dda707e3e0e9ced86cf2797e1c";
+      sha256 = "1abamk3p7xwfvbsg090rj5zzxjyw1q3xashmgy4gwfz188nvlwbk";
+    })
+  ];
+
+  postPatch = ''
+    substituteInPlace tools/hid2hci.rules \
+      --replace /sbin/udevadm ${systemd}/bin/udevadm \
+      --replace "hid2hci " "$out/lib/udev/hid2hci "
+    # Disable some tests:
+    # - test-mesh-crypto depends on the following kernel settings:
+    #   CONFIG_CRYPTO_[USER|USER_API|USER_API_AEAD|USER_API_HASH|AES|CCM|AEAD|CMAC]
+    if [[ ! -f unit/test-mesh-crypto.c ]]; then echo "unit/test-mesh-crypto.c no longer exists"; false; fi
+    echo 'int main() { return 77; }' > unit/test-mesh-crypto.c
+  '';
+
   buildInputs = [
     alsa-lib
     dbus
@@ -48,17 +72,6 @@ in stdenv.mkDerivation rec {
 
   outputs = [ "out" "dev" ] ++ lib.optional doCheck "test";
 
-  postPatch = ''
-    substituteInPlace tools/hid2hci.rules \
-      --replace /sbin/udevadm ${systemd}/bin/udevadm \
-      --replace "hid2hci " "$out/lib/udev/hid2hci "
-    # Disable some tests:
-    # - test-mesh-crypto depends on the following kernel settings:
-    #   CONFIG_CRYPTO_[USER|USER_API|USER_API_AEAD|USER_API_HASH|AES|CCM|AEAD|CMAC]
-    if [[ ! -f unit/test-mesh-crypto.c ]]; then echo "unit/test-mesh-crypto.c no longer exists"; false; fi
-    echo 'int main() { return 77; }' > unit/test-mesh-crypto.c
-  '';
-
   configureFlags = [
     "--localstatedir=/var"
     "--enable-library"
