From: "Matt Huszagh" <huszaghmatt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] vivado: move pre-build patching to postPatch
Date: Sat, 18 Jul 2020 18:58:10 +0000
Message-ID: <93436.patch.665fa0b17b6d@nixpkgs.nixlore.dev>
In-Reply-To: <93436@nixpkgs.nixlore.dev>
References: <93436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93436/commits/665fa0b17b6d63e8aa8ee686d0827ee93a54b222
X-GitHub-Login: matthuszagh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/electronics/vivado/default.nix       | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/science/electronics/vivado/default.nix b/pkgs/applications/science/electronics/vivado/default.nix
index 792ea9beca97..0eac3c2d7178 100644
--- a/pkgs/applications/science/electronics/vivado/default.nix
+++ b/pkgs/applications/science/electronics/vivado/default.nix
@@ -48,6 +48,15 @@ stdenv.mkDerivation rec {
     sha256 = "06pb4wjz76wlwhhzky9vkyi4aq6775k63c2kw3j9prqdipxqzf9j";
   };
 
+  postPatch = ''
+    patchShebangs xsetup
+
+    patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
+             tps/lnx64/jre/bin/java
+
+    sed -i -- 's|/bin/rm|rm|g' xsetup
+  '';
+
   buildPhase = ''
     echo "running installer..."
 
@@ -63,15 +72,8 @@ stdenv.mkDerivation rec {
     CreateFileAssociation=0
     EOF
 
-    patchShebangs .
-
-    patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
-             tps/lnx64/jre/bin/java
-
     mkdir -p $out/opt
 
-    sed -i -- 's|/bin/rm|rm|g' xsetup
-
     # The installer will be killed as soon as it says that post install tasks have failed.
     # This is required because it tries to run the unpatched scripts to check if the installation
     # has succeeded. However, these scripts will fail because they have not been patched yet,
