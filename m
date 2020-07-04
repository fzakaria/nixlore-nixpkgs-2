From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Revert "qt5.qtwebkit: Fix paths in pc files"
Date: Sat, 04 Jul 2020 22:19:27 +0000
Message-ID: <92298.patch.f38d3df11c5b@nixpkgs.nixlore.dev>
In-Reply-To: <92298@nixpkgs.nixlore.dev>
References: <92298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92298/commits/f38d3df11c5b7f7253e12649afaa0e47145dab7b
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit dee73775088d8a81a9bbe970049385c5063c2b80.
---
 pkgs/development/libraries/qt-5/modules/qtwebkit.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/libraries/qt-5/modules/qtwebkit.nix b/pkgs/development/libraries/qt-5/modules/qtwebkit.nix
index 12e19af75f0f..1133623483af 100644
--- a/pkgs/development/libraries/qt-5/modules/qtwebkit.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtwebkit.nix
@@ -34,9 +34,6 @@ qtModule {
     bison flex gdb gperf perl pkgconfig python2 ruby
   ] ++ optional usingAnnulenWebkitFork cmake;
 
-  # Temporary fix for https://github.com/NixOS/nixpkgs/commit/be1b22538a60e52987d238bb11f93043682b6e9a
-  setOutputFlags = true;
-
   cmakeFlags = optionals usingAnnulenWebkitFork ([ "-DPORT=Qt" ]
     ++ optionals stdenv.isDarwin [
       "-DQt5Multimedia_DIR=${getDev qtmultimedia}/lib/cmake/Qt5Multimedia"
