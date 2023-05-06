From: =?utf-8?q?Federico_Dami=C3=A1n_Schonborn?= <fdschonborn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] opensurge: init at 0.6.0.3
Date: Sat, 06 May 2023 19:00:48 +0000
Message-ID: <230379.patch.f6129b8deb42@nixpkgs.nixlore.dev>
In-Reply-To: <230379@nixpkgs.nixlore.dev>
References: <230379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230379/commits/f6129b8deb42aad563d30aad606c7a5e0b30ba75
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Federico Damián Schonborn <fdschonborn@gmail.com>
---
 pkgs/games/opensurge/default.nix | 44 ++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix  |  2 ++
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/games/opensurge/default.nix

diff --git a/pkgs/games/opensurge/default.nix b/pkgs/games/opensurge/default.nix
new file mode 100644
index 000000000000..5ff22a42e403
--- /dev/null
+++ b/pkgs/games/opensurge/default.nix
@@ -0,0 +1,44 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, allegro5
+, surgescript
+}:
+
+stdenv.mkDerivation rec {
+  pname = "opensurge";
+  version = "0.6.0.3";
+
+  src = fetchFromGitHub {
+    owner = "alemart";
+    repo = "opensurge";
+    rev = "v${version}";
+    hash = "sha256-pawdanCGUzezGlHMia3fpdtNU1FI04uJUYEctRkWKno=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  buildInputs = [
+    allegro5
+    surgescript
+  ];
+
+  cmakeFlags = [
+    "-DGAME_BINDIR=${placeholder "out"}/bin"
+    "-DGAME_DATADIR=${placeholder "out"}/share/opensurge"
+    "-DDESKTOP_ICON_PATH=${placeholder "out"}/share/pixmaps"
+    "-DDESKTOP_METAINFO_PATH=${placeholder "out"}/share/metainfo"
+    "-DDESKTOP_ENTRY_PATH=${placeholder "out"}/share/applications"
+  ];
+
+  meta = with lib; {
+    description = "A fun 2D retro platformer inspired by Sonic games and a game creation system";
+    homepage = "https://opensurge2d.org/";
+    changelog = "https://github.com/alemart/opensurge/blob/${src.rev}/CHANGES.md";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ federicoschonborn ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 02cb23e0da26..554f22f83135 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -36471,6 +36471,8 @@ with pkgs;
 
   opensoldat = callPackage ../games/opensoldat { };
 
+  opensurge = callPackage ../games/opensurge { };
+
   portmod = callPackage ../games/portmod { };
 
   tetrio-desktop = callPackage ../games/tetrio-desktop { };
