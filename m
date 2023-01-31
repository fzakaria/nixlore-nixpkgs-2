From: "Jason Yundt" <jason@jasonyundt.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] ecwolf: fix executable not being added to PATH
Date: Tue, 31 Jan 2023 21:29:47 +0000
Message-ID: <213856.patch.d3bb475232cc@nixpkgs.nixlore.dev>
In-Reply-To: <213856@nixpkgs.nixlore.dev>
References: <213856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213856/commits/d3bb475232cc332605e58c6bb74741bb057f6257
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Guillaume Girol <symphorien+git@xlumurb.eu>
---
 pkgs/games/ecwolf/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/games/ecwolf/default.nix b/pkgs/games/ecwolf/default.nix
index b5f0c5152c18..34c186f7f2dc 100644
--- a/pkgs/games/ecwolf/default.nix
+++ b/pkgs/games/ecwolf/default.nix
@@ -33,6 +33,12 @@ stdenv.mkDerivation rec {
     sed -i -e "s|include(\''${CMAKE_CURRENT_SOURCE_DIR}/macosx/install.txt)||" src/CMakeLists.txt
   '';
 
+  # ECWolf installs its binary to the games/ directory, but Nix only adds bin/
+  # directories to the PATH.
+  postInstall = ''
+    mv "$out/games" "$out/bin"
+  '';
+
   meta = with lib; {
     description = "Enhanched SDL-based port of Wolfenstein 3D for various platforms";
     homepage = "https://maniacsvault.net/ecwolf/";
