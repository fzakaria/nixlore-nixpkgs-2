From: "Dzmitry Malyshau" <kvark@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] marp: update to 1.4.2
Date: Wed, 24 Nov 2021 22:57:00 +0000
Message-ID: <147311.patch.ff5c1610eff3@nixpkgs.nixlore.dev>
In-Reply-To: <147311@nixpkgs.nixlore.dev>
References: <147311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147311/commits/ff5c1610eff3028e2ee1eccacf1a1b02f2182fc8
X-GitHub-Login: kvark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/marp/default.nix | 27 ++++++++++-------------
 1 file changed, 12 insertions(+), 15 deletions(-)

diff --git a/pkgs/applications/office/marp/default.nix b/pkgs/applications/office/marp/default.nix
index c223fa40cc4b..ccfe6ff2c6e8 100644
--- a/pkgs/applications/office/marp/default.nix
+++ b/pkgs/applications/office/marp/default.nix
@@ -1,37 +1,34 @@
-{ lib, stdenv, fetchurl, atomEnv, libXScrnSaver, gtk2 }:
+{ lib, stdenv, fetchurl  }:
 
 stdenv.mkDerivation rec {
   pname = "marp";
-  version = "0.0.14";
+  version = "1.4.2";
 
   src = fetchurl {
-    url = "https://github.com/yhatt/marp/releases/download/v${version}/${version}-Marp-linux-x64.tar.gz";
-    sha256 = "0nklzxwdx5llzfwz1hl2jpp2kwz78w4y63h5l00fh6fv6zisw6j4";
+    url = "https://github.com/marp-team/marp-cli/releases/download/v${version}/marp-cli-v${version}-linux.tar.gz";
+    sha256 = "sha256-URdpmuveb9xEyeHLABeyObZjT6XaXv9tPgrxH9XdBZk=";
   };
 
   unpackPhase = ''
-    mkdir {locales,resources}
-    tar --delay-directory-restore -xf $src
-    chmod u+x {locales,resources}
+    tar -xf $src
   '';
 
   installPhase = ''
-    mkdir -p $out/lib/marp $out/bin
-    cp -r ./* $out/lib/marp
-    ln -s $out/lib/marp/Marp $out/bin
+    mkdir -p $out/bin/
+    cp -r ./marp $out/bin/
   '';
 
   postFixup = ''
     patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
-      --set-rpath "${atomEnv.libPath}:${lib.makeLibraryPath [ libXScrnSaver gtk2 ]}:$out/lib/marp" \
-      $out/bin/Marp
+      --set-rpath "${lib.makeLibraryPath [ stdenv.cc.cc.lib ]}" \
+      $out/bin/marp
   '';
 
   meta = with lib; {
-    description = "Markdown presentation writer, powered by Electron";
-    homepage = "https://yhatt.github.io/marp/";
+    description = "CLI interface for Marp and Marpit based converters";
+    homepage = "https://marp.app/";
     license = licenses.mit;
-    maintainers = [ maintainers.puffnfresh ];
+    maintainers = with maintainers; [ puffnfresh kvark ];
     platforms = [ "x86_64-linux" ];
   };
 }
