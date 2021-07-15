From: "Savanni D'Gerinel" <savanni@luminescent-dreams.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] 1password-gui: 8.0.34 - 8.1.1 + refactor
Date: Thu, 15 Jul 2021 12:42:14 +0000
Message-ID: <130270.patch.770320d1899f@nixpkgs.nixlore.dev>
In-Reply-To: <130270@nixpkgs.nixlore.dev>
References: <130270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130270/commits/770320d1899ff2be8e49a009adfd3adf74ce2fd2
X-GitHub-Login: savannidgerinel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

8.1.1 has been out for a few weeks. In addition to updating, I am also setting up attributes to make the version, hash, and channel overridable so folks (including myself) can easily switch to beta versions.
---
 .../misc/1password-gui/default.nix            | 29 +++++++++++--------
 1 file changed, 17 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/misc/1password-gui/default.nix b/pkgs/applications/misc/1password-gui/default.nix
index b4b55fa264dd..fbd11b1c9a6a 100644
--- a/pkgs/applications/misc/1password-gui/default.nix
+++ b/pkgs/applications/misc/1password-gui/default.nix
@@ -28,15 +28,16 @@
 , nss
 , pango
 , systemd
+, udev
 , xdg-utils
 }:
 stdenv.mkDerivation rec {
   pname = "1password";
-  version = "8.0.34";
+  version = "8.1.1";
 
   src = fetchurl {
     url = "https://downloads.1password.com/linux/tar/stable/x86_64/1password-${version}.x64.tar.gz";
-    sha256 = "0mp119v5vgsva7pnxpsbq4xhh4vbhwv7ga9b5b7f6slx3biy1wmh";
+    sha256 = "0y39sfhj9xrgprh01i9apzfkqzm6pdhjc8x59x5p5djjjvxbcwmy";
   };
 
   nativeBuildInputs = [ makeWrapper ];
@@ -95,19 +96,23 @@ stdenv.mkDerivation rec {
         patchelf --set-rpath ${rpath}:$out/share/1password $file
       done
 
+      # I'm adding udev to the LD_LIBRARY_PATH. Electron is trying to open it
+      # via dlopen(), and for some reason that doesn't seem to be impacted from the
+      # rpath.
       makeWrapper $out/share/1password/1password $out/bin/1password \
-        --prefix PATH : ${xdg-utils}/bin
+        --prefix PATH : ${lib.makeBinPath [ xdg-utils ]} \
+        --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ udev ]}
 
       runHook postInstall
     '';
 
-  passthru.updateScript = ./update.sh;
+    passthru.updateScript = ./update.sh;
 
-  meta = with lib; {
-    description = "Multi-platform password manager";
-    homepage = "https://1password.com/";
-    license = licenses.unfree;
-    maintainers = with maintainers; [ timstott savannidgerinel ];
-    platforms = [ "x86_64-linux" ];
-  };
-}
+    meta = with lib; {
+      description = "Multi-platform password manager";
+      homepage = "https://1password.com/";
+      license = licenses.unfree;
+      maintainers = with maintainers; [ timstott savannidgerinel ];
+      platforms = [ "x86_64-linux" ];
+    };
+  }
