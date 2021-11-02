From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ksnip: fix qt wrapping
Date: Tue, 02 Nov 2021 05:31:19 +0000
Message-ID: <144192.patch.aeebe4de10ab@nixpkgs.nixlore.dev>
In-Reply-To: <144192@nixpkgs.nixlore.dev>
References: <144192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144192/commits/aeebe4de10ab27887db6f500827a2d1f17059f90
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/ksnip/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/ksnip/default.nix b/pkgs/tools/misc/ksnip/default.nix
index d78b45d9b7ac..c93016fe55c7 100644
--- a/pkgs/tools/misc/ksnip/default.nix
+++ b/pkgs/tools/misc/ksnip/default.nix
@@ -5,6 +5,7 @@
 , fetchFromGitHub
 , kcolorpicker
 , kimageannotator
+, wrapQtAppsHook
 , qtsvg
 , qttranslations
 , qtx11extras
@@ -21,11 +22,10 @@ stdenv.mkDerivation rec {
     sha256 = "1izsk586n9fbm0di0hj6pxs7r0a6w554gpad1ghf247icr0pfc1l";
   };
 
-  dontWrapQtApps = true;
-
   nativeBuildInputs = [
     cmake
     extra-cmake-modules
+    wrapQtAppsHook
   ];
 
   buildInputs = [
