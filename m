From: "cameronfyfe" <cameron.j.fyfe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slic3r: fix slic3r for non-gnome users
Date: Sun, 02 Apr 2023 07:42:17 +0000
Message-ID: <224331.patch.cf6c3a0ce2a0@nixpkgs.nixlore.dev>
In-Reply-To: <224331@nixpkgs.nixlore.dev>
References: <224331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224331/commits/cf6c3a0ce2a019e69f5fc70cea50f88e05647781
X-GitHub-Login: cameronfyfe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/slic3r/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/slic3r/default.nix b/pkgs/applications/misc/slic3r/default.nix
index f973cf591593..2a7ff5940b4f 100644
--- a/pkgs/applications/misc/slic3r/default.nix
+++ b/pkgs/applications/misc/slic3r/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchFromGitHub, perl, makeWrapper
-, makeDesktopItem, which, perlPackages, boost
+, makeDesktopItem, which, perlPackages, boost, wrapGAppsHook
 }:
 
 stdenv.mkDerivation rec {
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-cf0QTOzhLyTcbJryCQoTVzU8kfrPV6SLpqi4s36X5N0=";
   };
 
-  nativeBuildInputs = [ makeWrapper which ];
+  nativeBuildInputs = [ makeWrapper which wrapGAppsHook ];
   buildInputs =
   [boost] ++
   (with perlPackages; [ perl
