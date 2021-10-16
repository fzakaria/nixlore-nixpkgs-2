From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] qt6.qtwayland: fix for new qtModule interface TODO rebase: fixup to e58d329
Date: Sat, 16 Oct 2021 14:45:05 +0000
Message-ID: <141883.patch.3129ae07ffdf@nixpkgs.nixlore.dev>
In-Reply-To: <141883@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883/commits/3129ae07ffdf4c20302b1ce1bd7bc133fd92a318
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/qt-6/modules/qtwayland.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtwayland.nix b/pkgs/development/libraries/qt-6/modules/qtwayland.nix
index 95183d937d3e..7179ee1c24b3 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwayland.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtwayland.nix
@@ -1,16 +1,14 @@
-{ pkg-config
-, qtModule
+{ qtModule
 , qtbase
+, libglvnd, libxkbcommon, vulkan-headers # TODO should be inherited from qtbase
 , wayland
-, libglvnd
-, libxkbcommon
-, vulkan-headers
 }:
 
+# TODO? enable more Qt Wayland Drivers
+
 qtModule {
   pname = "qtwayland";
   qtInputs = [ qtbase ];
   buildInputs = [ wayland libglvnd libxkbcommon vulkan-headers ];
-  nativeBuildInputs = [ pkg-config ];
-  outputs = [ "out" "dev" ];
+  hasPlugins = true;
 }
