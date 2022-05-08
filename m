From: "Minijackson" <minijackson@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] waylandpp: remove useless defaults for optional dependencies
Date: Sun, 08 May 2022 21:33:33 +0000
Message-ID: <172097.patch.bdfd36679c00@nixpkgs.nixlore.dev>
In-Reply-To: <172097@nixpkgs.nixlore.dev>
References: <172097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172097/commits/bdfd36679c00782130a6cde62e2676d0773e1a0c
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also remove the useless assert
---
 pkgs/development/libraries/waylandpp/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/waylandpp/default.nix b/pkgs/development/libraries/waylandpp/default.nix
index 928f1ec8b03d..c0b48ea17c6f 100644
--- a/pkgs/development/libraries/waylandpp/default.nix
+++ b/pkgs/development/libraries/waylandpp/default.nix
@@ -9,12 +9,10 @@
 , libffi
 , buildPackages
 , docSupport ? true
-, doxygen ? null
-, graphviz ? null
+, doxygen
+, graphviz
 }:
 
-assert docSupport -> doxygen != null;
-
 stdenv.mkDerivation rec {
   pname = "waylandpp";
   version = "1.0.0";
