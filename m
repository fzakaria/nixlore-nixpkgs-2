From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] prismlauncher: use ninja
Date: Thu, 17 Nov 2022 22:13:29 +0000
Message-ID: <201686.patch.11a823d60a7f@nixpkgs.nixlore.dev>
In-Reply-To: <201686@nixpkgs.nixlore.dev>
References: <201686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201686/commits/11a823d60a7f9945b610b7217e148a7081647d18
X-GitHub-Login: tim-tx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e93cb0ad0f5f044cd43cdbe61371ff450b908cc7)

this allows for faster builds and follows changes from upstream
---
 pkgs/games/prismlauncher/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/games/prismlauncher/default.nix b/pkgs/games/prismlauncher/default.nix
index b3875245f872..fe3c7c9268f5 100644
--- a/pkgs/games/prismlauncher/default.nix
+++ b/pkgs/games/prismlauncher/default.nix
@@ -2,6 +2,7 @@
 , stdenv
 , fetchFromGitHub
 , cmake
+, ninja
 , jdk8
 , jdk17
 , zlib
@@ -43,7 +44,7 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-7tptHKWkbdxTn6VIPxXE1K3opKRiUW2zv9r6J05dcS8=";
   };
 
-  nativeBuildInputs = [ extra-cmake-modules cmake file jdk17 wrapQtAppsHook ];
+  nativeBuildInputs = [ extra-cmake-modules cmake file jdk17 ninja wrapQtAppsHook ];
   buildInputs = [
     qtbase
     qtsvg
