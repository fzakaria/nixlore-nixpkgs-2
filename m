From: "Ilya" <EvilMav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] qucs-s: add qtwayland input as recommended for Qt6
Date: Mon, 27 Mar 2023 12:09:09 +0000
Message-ID: <223378.patch.f7bfe50fc4cc@nixpkgs.nixlore.dev>
In-Reply-To: <223378@nixpkgs.nixlore.dev>
References: <223378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223378/commits/f7bfe50fc4cc8d8e39edb702786036f2ca27114f
X-GitHub-Login: evilmav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Tungsten842 <quantmint@protonmail.com>
---
 pkgs/applications/science/electronics/qucs-s/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/science/electronics/qucs-s/default.nix b/pkgs/applications/science/electronics/qucs-s/default.nix
index 2a8995a68ea0..2bd0d117d4f0 100644
--- a/pkgs/applications/science/electronics/qucs-s/default.nix
+++ b/pkgs/applications/science/electronics/qucs-s/default.nix
@@ -6,6 +6,7 @@
 , qtbase
 , qttools
 , qtsvg
+, qtwayland
 , wrapQtAppsHook
 , libX11
 , cmake
@@ -27,7 +28,7 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ wrapQtAppsHook cmake ];
-  buildInputs = [ flex bison qtbase qttools qtsvg libX11 gperf adms ] ++ kernels;
+  buildInputs = [ flex bison qtbase qttools qtsvg qtwayland libX11 gperf adms ] ++ kernels;
 
   # Make custom kernels avaible from qucs-s
   qtWrapperArgs = [ "--prefix" "PATH" ":" (lib.makeBinPath kernels) ];
