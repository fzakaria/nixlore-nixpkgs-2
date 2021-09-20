From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt5.qtbase: Enable parallel building
Date: Mon, 20 Sep 2021 21:52:26 +0000
Message-ID: <138755.patch.dfe2998cba24@nixpkgs.nixlore.dev>
In-Reply-To: <138755@nixpkgs.nixlore.dev>
References: <138755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138755/commits/dfe2998cba241f28469396264870a1f4ac576c87
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 54a62ba0080cc5d40567dc0f492389e199c6e3a9)
---
 pkgs/development/libraries/qt-5/modules/qtbase.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
index 0d0bef342b02..2536e03bc757 100644
--- a/pkgs/development/libraries/qt-5/modules/qtbase.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtbase.nix
@@ -94,6 +94,8 @@ stdenv.mkDerivation {
 
   propagatedNativeBuildInputs = [ lndir ];
 
+  enableParallelBuilding = true;
+
   outputs = [ "bin" "dev" "out" ];
 
   inherit patches;
