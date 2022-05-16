From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_3/3]_networkmanager=5Fstrongswan:_1.5.2_=E2=86=92_1.6.0?=
Date: Mon, 16 May 2022 17:47:48 +0000
Message-ID: <173291.patch.681d6869d1cf@nixpkgs.nixlore.dev>
In-Reply-To: <173291@nixpkgs.nixlore.dev>
References: <173291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173291/commits/681d6869d1cf4a0ec9ca37643d35ce8ae92dee1c
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/strongswan/strongswan/blob/846201a686cc1bab1405b0ea23d360279f49c2c4/src/frontends/gnome/NEWS#L1-L5
---
 .../networking/networkmanager/strongswan/default.nix   | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/networking/networkmanager/strongswan/default.nix b/pkgs/tools/networking/networkmanager/strongswan/default.nix
index 3201169e87e1..e080ca17db13 100644
--- a/pkgs/tools/networking/networkmanager/strongswan/default.nix
+++ b/pkgs/tools/networking/networkmanager/strongswan/default.nix
@@ -6,18 +6,20 @@
 , networkmanager
 , strongswanNM
 , gtk3
+, gtk4
 , gnome
 , libsecret
 , libnma
+, libnma-gtk4
 }:
 
 stdenv.mkDerivation rec {
   pname = "NetworkManager-strongswan";
-  version = "1.5.2";
+  version = "1.6.0";
 
   src = fetchurl {
     url = "https://download.strongswan.org/NetworkManager/${pname}-${version}.tar.bz2";
-    sha256 = "0sc1yzlxjfvl58hjjw99bchqc4061i3apw254z61v22k4sajnif8";
+    sha256 = "bbyA9qCboM9hBKMXhJWXgEFN13Fl4pY6zWZXwowlRMI=";
   };
 
   nativeBuildInputs = [
@@ -30,14 +32,16 @@ stdenv.mkDerivation rec {
     strongswanNM
     libsecret
     gtk3
+    gtk4
     libnma
+    libnma-gtk4
   ];
 
   configureFlags = [
-    "--without-libnm-glib"
     "--with-charon=${strongswanNM}/libexec/ipsec/charon-nm"
     "--with-nm-libexecdir=${placeholder "out"}/libexec"
     "--with-nm-plugindir=${placeholder "out"}/lib/NetworkManager"
+    "--with-gtk4"
   ];
 
   PKG_CONFIG_LIBNM_VPNSERVICEDIR = "${placeholder "out"}/lib/NetworkManager/VPN";
