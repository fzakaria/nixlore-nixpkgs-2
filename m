From: "QuantMint" <quantmint@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] wireshark: add more dependencies
Date: Sat, 04 Mar 2023 11:49:36 +0000
Message-ID: <219480.patch.55a25b0acaa2@nixpkgs.nixlore.dev>
In-Reply-To: <219480@nixpkgs.nixlore.dev>
References: <219480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219480/commits/55a25b0acaa26956ac3e335711a603008ca6ab1a
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/sniffers/wireshark/default.nix | 27 ++++++++++++++++---
 1 file changed, 24 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/sniffers/wireshark/default.nix b/pkgs/applications/networking/sniffers/wireshark/default.nix
index 3ac1d8cd94aa..14f8db6a7e84 100644
--- a/pkgs/applications/networking/sniffers/wireshark/default.nix
+++ b/pkgs/applications/networking/sniffers/wireshark/default.nix
@@ -14,7 +14,18 @@
 , gnutls
 , libgcrypt
 , libgpg-error
-, geoip
+, libmaxminddb
+, libopus
+, bcg729
+, spandsp3
+, libkrb5
+, speexdsp
+, libsmi
+, lz4
+, snappy
+, zstd
+, minizip
+, sbc
 , openssl
 , lua5
 , python3
@@ -83,13 +94,23 @@ stdenv.mkDerivation {
     libgcrypt
     libgpg-error
     gnutls
-    geoip
+    libmaxminddb
+    libopus
+    bcg729
+    spandsp3
+    libkrb5
+    speexdsp
+    libsmi
+    lz4
+    snappy
+    zstd
+    minizip
     c-ares
     glib
     zlib
   ] ++ lib.optionals withQt (with qt5; [ qtbase qtmultimedia qtsvg qttools ])
   ++ lib.optionals (withQt && stdenv.isLinux) [ qt5.qtwayland ]
-  ++ lib.optionals stdenv.isLinux [ libcap libnl ]
+  ++ lib.optionals stdenv.isLinux [ libcap libnl sbc ]
   ++ lib.optionals stdenv.isDarwin [ SystemConfiguration ApplicationServices gmp ]
   ++ lib.optionals (withQt && stdenv.isDarwin) (with qt5; [ qtmacextras ]);
 
