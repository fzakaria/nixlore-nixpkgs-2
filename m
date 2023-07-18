From: "Mike Russo" <russomichaelb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tiled: add qtwayland to qt-env
Date: Tue, 18 Jul 2023 02:55:51 +0000
Message-ID: <244099.patch.4cb064085206@nixpkgs.nixlore.dev>
In-Reply-To: <244099@nixpkgs.nixlore.dev>
References: <244099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244099/commits/4cb06408520649ced71ef0c472ea48e4360c6ea1
X-GitHub-Login: miker2049
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes issue where tiled does not load under wayland, giving
"Could not find the Qt platform plugin 'wayland'" as an error.

tiled: add qtwayland to tiled-qt-env
---
 pkgs/applications/editors/tiled/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/tiled/default.nix b/pkgs/applications/editors/tiled/default.nix
index 6f1b267f9615..2db91da94d31 100644
--- a/pkgs/applications/editors/tiled/default.nix
+++ b/pkgs/applications/editors/tiled/default.nix
@@ -9,13 +9,14 @@
 , qtdeclarative
 , qttools
 , qtsvg
+, qtwayland
 , zlib
 , zstd
 , libGL
 }:
 
 let
-  qtEnv = env "tiled-qt-env" [ qtbase qtdeclarative qtsvg qttools ];
+  qtEnv = env "tiled-qt-env" [ qtbase qtdeclarative qtsvg qttools qtwayland ];
 in
 
 stdenv.mkDerivation rec {
