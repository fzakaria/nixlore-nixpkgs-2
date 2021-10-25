From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elements: 0.18.1.12 -> 0.21.0
Date: Mon, 25 Oct 2021 21:11:53 +0000
Message-ID: <142894.patch.05b60061ace0@nixpkgs.nixlore.dev>
In-Reply-To: <142894@nixpkgs.nixlore.dev>
References: <142894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142894/commits/05b60061ace07a110cfa0451415331b3372bf888
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/blockchains/elements/default.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/blockchains/elements/default.nix b/pkgs/applications/blockchains/elements/default.nix
index c44f2078dae3..63914af6f3c2 100644
--- a/pkgs/applications/blockchains/elements/default.nix
+++ b/pkgs/applications/blockchains/elements/default.nix
@@ -17,7 +17,6 @@
 , qtbase ? null
 , qttools ? null
 , python3
-, openssl
 , withGui
 , withWallet ? true
 }:
@@ -25,11 +24,11 @@
 with lib;
 stdenv.mkDerivation rec {
   pname = if withGui then "elements" else "elementsd";
-  version = "0.18.1.12";
+  version = "0.21.0";
 
   src = fetchurl {
     url = "https://github.com/ElementsProject/elements/archive/elements-${version}.tar.gz";
-    sha256 = "84a51013596b09c62913649ac90373622185f779446ee7e65b4b258a2876609f";
+    sha256 = "0d9mcb0nw9qqhv0jhpddi9i4iry3w7b5jifsl5kpcw82qrkvgfgj";
   };
 
   nativeBuildInputs =
@@ -38,7 +37,7 @@ stdenv.mkDerivation rec {
     ++ optionals stdenv.isDarwin [ hexdump ]
     ++ optionals withGui [ wrapQtAppsHook ];
 
-  buildInputs = [ boost libevent miniupnpc zeromq zlib openssl ]
+  buildInputs = [ boost libevent miniupnpc zeromq zlib ]
     ++ optionals withWallet [ db48 sqlite ]
     ++ optionals withGui [ qrencode qtbase qttools ];
 
@@ -79,8 +78,5 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ prusnak ];
     license = licenses.mit;
     platforms = platforms.unix;
-    # Qt GUI is currently broken in upstream
-    # No rule to make target 'qt/res/rendered_icons/about.png', needed by 'qt/qrc_bitcoin.cpp'.
-    broken = withGui;
   };
 }
