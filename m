From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goldendict: 2022-05-10 -> 1.5.0
Date: Tue, 27 Jun 2023 06:33:25 +0000
Message-ID: <240054.patch.4b521a61df7f@nixpkgs.nixlore.dev>
In-Reply-To: <240054@nixpkgs.nixlore.dev>
References: <240054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240054/commits/4b521a61df7f578b56015a6b70ce2e41e6d26bba
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/goldendict/default.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/misc/goldendict/default.nix b/pkgs/applications/misc/goldendict/default.nix
index 097dbe58ec54..1222fefab07a 100644
--- a/pkgs/applications/misc/goldendict/default.nix
+++ b/pkgs/applications/misc/goldendict/default.nix
@@ -1,6 +1,7 @@
-{ lib, stdenv, mkDerivation, fetchFromGitHub, pkg-config
+{ lib, stdenv, fetchFromGitHub, pkg-config
 , libXtst, libvorbis, hunspell, lzo, xz, bzip2, libiconv
 , qtbase, qtsvg, qtwebkit, qtx11extras, qttools, qmake
+, wrapQtAppsHook
 , withCC ? true, opencc
 , withEpwing ? true, libeb
 , withExtraTiff ? true, libtiff
@@ -8,20 +9,19 @@
 , withMultimedia ? true
 , withZim ? true, zstd }:
 
-mkDerivation rec {
+stdenv.mkDerivation rec {
   pname = "goldendict";
-  version = "2022-05-10";
+  version = "1.5.0";
 
   src = fetchFromGitHub {
     owner = "goldendict";
     repo = pname;
-    rev = "f810c6bd724e61977b4e94ca2d8abfa5bd766379";
-    sha256 = "sha256-gNM+iahoGQy8TlNFLQx5ksITzQznv7MWMX/88QCTnL0";
+    rev = "v${version}";
+    hash = "sha256-80o8y+mbzpyMQYUGHYs/zgQT23nLVCs7Jcr8FbbXn8M=";
   };
 
   patches = [
     ./0001-dont-check-for-updates.patch
-  ] ++ lib.optionals stdenv.isDarwin [
     ./0001-dont-use-maclibs.patch
   ];
 
@@ -31,7 +31,7 @@ mkDerivation rec {
       --replace "opencc.2" "opencc"
   '';
 
-  nativeBuildInputs = [ pkg-config qmake ];
+  nativeBuildInputs = [ pkg-config qmake wrapQtAppsHook ];
   buildInputs = [
     qtbase qtsvg qtwebkit qttools
     libvorbis hunspell xz lzo
