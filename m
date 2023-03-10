From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] v4l-utils: move wrapQtAppsHook to buildInputs
Date: Fri, 10 Mar 2023 03:56:39 +0000
Message-ID: <220431.patch.c20c0ffc4397@nixpkgs.nixlore.dev>
In-Reply-To: <220431@nixpkgs.nixlore.dev>
References: <220431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220431/commits/c20c0ffc4397148e33ab85f8cf85081df5675661
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wrapQtAppsHook is currently in nativeBuildInputs, which causes it to
attempt to use the buildPlatform's QT libraries.  Let's fix cross by
moving it to buildInputs.
---
 pkgs/os-specific/linux/v4l-utils/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/v4l-utils/default.nix b/pkgs/os-specific/linux/v4l-utils/default.nix
index f8d0c9be0d90..a7e2dd380118 100644
--- a/pkgs/os-specific/linux/v4l-utils/default.nix
+++ b/pkgs/os-specific/linux/v4l-utils/default.nix
@@ -33,11 +33,12 @@ in stdenv.mkDerivation rec {
     ln -s "$dev/include/libv4l1-videodev.h" "$dev/include/videodev.h"
   '';
 
-  nativeBuildInputs = [ pkg-config perl ] ++ lib.optional withQt wrapQtAppsHook;
+  nativeBuildInputs = [ pkg-config perl ];
 
   buildInputs = [ udev ]
     ++ lib.optional (!stdenv.hostPlatform.isGnu) argp-standalone
-    ++ lib.optionals withQt [ alsa-lib libX11 qtbase libGLU ];
+    ++ lib.optionals withQt [ alsa-lib libX11 qtbase libGLU ]
+    ++ lib.optional withQt wrapQtAppsHook;
 
   propagatedBuildInputs = [ libjpeg ];
 
