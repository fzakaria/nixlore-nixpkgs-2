From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libsigrok: remove librevisa dependency
Date: Fri, 23 Sep 2022 16:42:31 +0000
Message-ID: <192647.patch.f7c695ba3723@nixpkgs.nixlore.dev>
In-Reply-To: <192647@nixpkgs.nixlore.dev>
References: <192647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192647/commits/f7c695ba3723f56f9ef185f0198123c53021db18
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/libsigrok/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/tools/libsigrok/default.nix b/pkgs/development/tools/libsigrok/default.nix
index 6df1a043b6ad..e2eb40471db3 100644
--- a/pkgs/development/tools/libsigrok/default.nix
+++ b/pkgs/development/tools/libsigrok/default.nix
@@ -8,7 +8,6 @@
 , libftdi1
 , check
 , libserialport
-, librevisa
 , doxygen
 , glibmm
 , python
@@ -31,7 +30,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ doxygen pkg-config python ];
   buildInputs = [
-    libzip glib libusb1 libftdi1 check libserialport librevisa glibmm hidapi
+    libzip glib libusb1 libftdi1 check libserialport glibmm hidapi
   ] ++ lib.optionals stdenv.isLinux [ libieee1284 bluez ];
 
   strictDeps = true;
