From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] qt6.qtModule: refactor meta TODO rebase fixup a67bd4f
Date: Sat, 16 Oct 2021 14:45:12 +0000
Message-ID: <141883.patch.a4569fb22566@nixpkgs.nixlore.dev>
In-Reply-To: <141883@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883/commits/a4569fb22566aeadda4c70c9829e8bb09fbf7bfe
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-6/qtModule.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/qtModule.nix b/pkgs/development/libraries/qt-6/qtModule.nix
index c4a9a96dbc1a..b40bb10ddc5c 100644
--- a/pkgs/development/libraries/qt-6/qtModule.nix
+++ b/pkgs/development/libraries/qt-6/qtModule.nix
@@ -1,7 +1,5 @@
 { lib, mkDerivation, perl, cmake }:
 
-let inherit (lib) licenses maintainers platforms; in
-
 { self, srcs, patches }:
 
 args:
@@ -138,7 +136,7 @@ mkDerivation (args // {
     ${args.postFixup or ""}
   '';
 
-  meta = {
+  meta = with lib; {
     homepage = "https://www.qt.io/";
     description = "A cross-platform application framework for C++";
     license = with licenses; [ fdl13 gpl2 lgpl21 lgpl3 ];
