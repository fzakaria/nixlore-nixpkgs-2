From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] qt6.qtwayland: init
Date: Sat, 16 Oct 2021 14:44:57 +0000
Message-ID: <141883.patch.ff2d32c0875b@nixpkgs.nixlore.dev>
In-Reply-To: <141883@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883/commits/ff2d32c0875bfb535dcbc07ed72ee725d0b84f59
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/qt-6/modules/qtwayland.nix            | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtwayland.nix b/pkgs/development/libraries/qt-6/modules/qtwayland.nix
index 9eb4a7d686b7..95183d937d3e 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwayland.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtwayland.nix
@@ -1,9 +1,16 @@
-{ qtModule, qtbase, wayland, pkg-config }:
+{ pkg-config
+, qtModule
+, qtbase
+, wayland
+, libglvnd
+, libxkbcommon
+, vulkan-headers
+}:
 
 qtModule {
   pname = "qtwayland";
   qtInputs = [ qtbase ];
-  buildInputs = [ wayland ];
+  buildInputs = [ wayland libglvnd libxkbcommon vulkan-headers ];
   nativeBuildInputs = [ pkg-config ];
-  outputs = [ "out" "dev" "bin" ];
+  outputs = [ "out" "dev" ];
 }
