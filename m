From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libguestfs-appliance: 1.40.1 -> 1.46.0
Date: Sun, 16 Apr 2023 17:26:38 +0000
Message-ID: <226509.patch.49fb0298225a@nixpkgs.nixlore.dev>
In-Reply-To: <226509@nixpkgs.nixlore.dev>
References: <226509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226509/commits/49fb0298225a4215c4d56e8c4222beb58052906b
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libguestfs/appliance.nix        | 34 +++++++++++++++----
 1 file changed, 27 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/libguestfs/appliance.nix b/pkgs/development/libraries/libguestfs/appliance.nix
index ad4a93517e92..1cedb03cb764 100644
--- a/pkgs/development/libraries/libguestfs/appliance.nix
+++ b/pkgs/development/libraries/libguestfs/appliance.nix
@@ -1,11 +1,31 @@
-{ fetchzip }:
+{ lib
+, stdenvNoCC
+, fetchurl
+}:
 
-fetchzip {
-  name = "libguestfs-appliance-1.40.1";
-  url = "http://download.libguestfs.org/binaries/appliance/appliance-1.40.1.tar.xz";
-  sha256 = "00863mm08p55cv6w8awp7y0lv894rcrm70mjwqfc8nc4yyb70xlm";
+stdenvNoCC.mkDerivation rec {
+  pname = "libguestfs-appliance";
+  version = "1.46.0";
 
-  meta = {
-    hydraPlatforms = []; # Hydra fails with "Output limit exceeded"
+  src = fetchurl {
+    url = "http://download.libguestfs.org/binaries/appliance/appliance-${version}.tar.xz";
+    hash = "sha256-p1UN5wv3y+V5dFMG5yM3bVf1vaoDzQnVv9apfwC4gNg=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    cp README.fixed initrd kernel root $out
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "VM appliance disk image used in libguestfs package";
+    homepage = "https://libguestfs.org";
+    license = with licenses; [ gpl2Plus lgpl2Plus ];
+    platforms = [ "i686-linux" "x86_64-linux" ];
+    hydraPlatforms = [ ]; # Hydra fails with "Output limit exceeded"
   };
 }
