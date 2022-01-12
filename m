From: "Potato Hatsue" <1793913507@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Wed, 12 Jan 2022 03:34:27 +0000
Message-ID: <154699.patch.64bf3158dd1b@nixpkgs.nixlore.dev>
In-Reply-To: <154699@nixpkgs.nixlore.dev>
References: <154699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154699/commits/64bf3158dd1bcec1007507ced6088ab1a7dce3b5
X-GitHub-Login: berberman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ivv <41924494+IvarWithoutBones@users.noreply.github.com>
---
 pkgs/tools/inputmethods/fcitx5/fcitx5-unikey.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-unikey.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-unikey.nix
index 8ce9c1a301c7..05b1deeed9f0 100644
--- a/pkgs/tools/inputmethods/fcitx5/fcitx5-unikey.nix
+++ b/pkgs/tools/inputmethods/fcitx5/fcitx5-unikey.nix
@@ -1,5 +1,6 @@
 { lib, stdenv, fetchFromGitHub, cmake, extra-cmake-modules, fcitx5, fcitx5-qt
-, ninja, gettext, qt5 }:
+, ninja, gettext, wrapQtAppsHook
+}:
 
 stdenv.mkDerivation rec {
   pname = "fcitx5-unikey";
@@ -12,7 +13,7 @@ stdenv.mkDerivation rec {
     sha256 = "BFIqMmjIC29Z4rATZEf+qQWrULU9Wkuk6WOUXDEPO10=";
   };
 
-  nativeBuildInputs = [ cmake extra-cmake-modules qt5.wrapQtAppsHook ];
+  nativeBuildInputs = [ cmake extra-cmake-modules wrapQtAppsHook ];
 
   buildInputs = [ fcitx5 fcitx5-qt ninja gettext ];
 
