From: "Jonas Nick" <jonasd.nick@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wasabiwallet: 2.0.1.3 -> 2.0.2
Date: Sun, 30 Oct 2022 22:03:20 +0000
Message-ID: <198723.patch.a4b30281b8fa@nixpkgs.nixlore.dev>
In-Reply-To: <198723@nixpkgs.nixlore.dev>
References: <198723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198723/commits/a4b30281b8fa156934fc4ee5a6f1fd8611b4dd3b
X-GitHub-Login: jonasnick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../blockchains/wasabiwallet/default.nix         | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/blockchains/wasabiwallet/default.nix b/pkgs/applications/blockchains/wasabiwallet/default.nix
index 70c67db31c99..c29d48ff78cf 100644
--- a/pkgs/applications/blockchains/wasabiwallet/default.nix
+++ b/pkgs/applications/blockchains/wasabiwallet/default.nix
@@ -8,6 +8,8 @@
 , openssl
 , xorg
 , zlib
+, libICE
+, libSM
 }:
 
 let
@@ -21,15 +23,17 @@ let
     stdenv.cc.cc.lib
     xorg.libX11
     zlib
+    libICE
+    libSM
   ];
 in
 stdenv.mkDerivation rec {
   pname = "wasabiwallet";
-  version = "2.0.1.3";
+  version = "2.0.2";
 
   src = fetchurl {
     url = "https://github.com/zkSNACKs/WalletWasabi/releases/download/v${version}/Wasabi-${version}.tar.gz";
-    sha256 = "sha256-cATqg/n4/BDQtuCVjHAx3EfMLmlX5EjeQ01gavy/L8o=";
+    sha256 = "sha256-0DFl+UFxQckRM2qXFqDpKaRQ5sIMUbNj7l3zKPKAOnQ=";
   };
 
   dontBuild = true;
@@ -48,11 +52,15 @@ stdenv.mkDerivation rec {
     mkdir -p $out/opt/${pname} $out/bin $out/share/applications
     cp -Rv . $out/opt/${pname}
     cd $out/opt/${pname}
-    for i in $(find . -type f -name '*.so') wassabee
+    BINARIES="wassabee \
+              Microservices/Binaries/lin64/Tor/tor \
+              Microservices/Binaries/lin64/bitcoind \
+              Microservices/Binaries/lin64/hwi"
+    for i in $(find . -type f -name '*.so') $BINARIES
       do
         patchelf --set-rpath ${libPath} $i
       done
-    patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" wassabee
+    patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" $BINARIES
     ln -s $out/opt/${pname}/wassabee $out/bin/${pname}
     cp -v $desktopItem/share/applications/* $out/share/applications
   '';
