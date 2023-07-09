From: "esthromeris" <esthromeris@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blackvoxel: init at 2.5
Date: Sun, 09 Jul 2023 09:14:04 +0000
Message-ID: <242445.patch.2e47793acbf4@nixpkgs.nixlore.dev>
In-Reply-To: <242445@nixpkgs.nixlore.dev>
References: <242445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242445/commits/2e47793acbf453aa9e2662e7332f6c87a4e5161c
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/blackvoxel/default.nix | 53 +++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix   |  2 ++
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/games/blackvoxel/default.nix

diff --git a/pkgs/games/blackvoxel/default.nix b/pkgs/games/blackvoxel/default.nix
new file mode 100644
index 000000000000..cb8125781137
--- /dev/null
+++ b/pkgs/games/blackvoxel/default.nix
@@ -0,0 +1,53 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, makeDesktopItem
+, imagemagick # for icon for desktop item
+, glew110
+, SDL
+}:
+
+stdenv.mkDerivation rec {
+  pname = "blackvoxel";
+  version = "2.5";
+
+  src = fetchFromGitHub {
+    owner = "Blackvoxel";
+    repo = "Blackvoxel";
+    rev = version;
+    hash = "sha256-Uj3TfxAsLddsPiWDcLKjpduqvgVjnESZM4YPHT90YYY=";
+  };
+
+  buildFlags = [ "BV_DATA_LOCATION_DIR=$(out)/data" ];
+
+  nativeBuildInputs = [ imagemagick ];
+
+  buildInputs = [ glew110 SDL ];
+
+  installFlags = [ "doinstall=true BV_DATA_INSTALL_DIR=$(out)/data BV_BINARY_INSTALL_DIR=$(out)/bin" ];
+
+  # data/gui/gametype_back.bmp isn't exactly the official icon but since
+  # there is no official icon I chose that one
+  postInstall = ''
+    convert gui/gametype_back.bmp blackvoxel.png
+    install -Dm644 blackvoxel.png $out/share/icons/hicolor/1024x1024/apps/blackvoxel.png
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = pname;
+      desktopName = "Blackvoxel";
+      exec = pname;
+      icon = pname;
+      categories = [ "Game" ];
+    })
+  ];
+
+  meta = with lib; {
+    description = "A Sci-Fi game with industry and automation";
+    homepage = "https://www.blackvoxel.com";
+    license = with licenses; [ gpl3Plus ];
+    maintainers = with maintainers; [ TheBrainScrambler ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 146c63597b6d..0cb47e01894c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -36856,6 +36856,8 @@ with pkgs;
     zig = buildPackages.zig_0_9;
   };
 
+  blackvoxel = callPackage ../games/blackvoxel { };
+
   blobby = callPackage ../games/blobby { };
 
   blobwars = callPackage ../games/blobwars { };
