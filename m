From: "Matt Huszagh" <huszaghmatt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] vivado: move buildPhase contents to installPhase
Date: Sat, 18 Jul 2020 18:58:11 +0000
Message-ID: <93436.patch.34747c138e22@nixpkgs.nixlore.dev>
In-Reply-To: <93436@nixpkgs.nixlore.dev>
References: <93436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93436/commits/34747c138e22bd94eb3a568651aacb0afa19c112
X-GitHub-Login: matthuszagh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/electronics/vivado/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/science/electronics/vivado/default.nix b/pkgs/applications/science/electronics/vivado/default.nix
index 0eac3c2d7178..713bdf4b2955 100644
--- a/pkgs/applications/science/electronics/vivado/default.nix
+++ b/pkgs/applications/science/electronics/vivado/default.nix
@@ -57,9 +57,9 @@ stdenv.mkDerivation rec {
     sed -i -- 's|/bin/rm|rm|g' xsetup
   '';
 
-  buildPhase = ''
-    echo "running installer..."
+  dontBuild = true;
 
+  installPhase = ''
     cat <<EOF > install_config.txt
     Edition=Vivado HL WebPACK
     Destination=$out/opt
@@ -116,8 +116,6 @@ stdenv.mkDerivation rec {
     ln -s $out/opt/SDK/$version/bin/xsdk $out/bin/xsdk
   '';
 
-  dontInstall = true;
-
   libPath = lib.makeLibraryPath [
     stdenv.cc.cc
     ncurses5
