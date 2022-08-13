From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wlr-protocols: move wayland-scanner from checkInputs to nativeBuildInputs, fix cross compilation
Date: Sat, 13 Aug 2022 12:18:21 +0000
Message-ID: <186434.patch.4aab8f161255@nixpkgs.nixlore.dev>
In-Reply-To: <186434@nixpkgs.nixlore.dev>
References: <186434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186434/commits/4aab8f1612551c8bbbbfe2cee4712ec6302cd6f5
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/wlroots/protocols.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/wlroots/protocols.nix b/pkgs/development/libraries/wlroots/protocols.nix
index 7fd0e40d0754..d2ff39d7d574 100644
--- a/pkgs/development/libraries/wlroots/protocols.nix
+++ b/pkgs/development/libraries/wlroots/protocols.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
   };
 
   strictDeps = true;
-  checkInputs = [ wayland-scanner ];
+  nativeBuildInputs = [ wayland-scanner ];
 
   patchPhase = ''
     substituteInPlace wlr-protocols.pc.in \
@@ -25,9 +25,7 @@ stdenv.mkDerivation rec {
   '';
 
   doCheck = true;
-  checkPhase = ''
-    make check
-  '';
+  checkTarget = "check";
 
   installFlags = [ "DESTDIR=$(out)" "PREFIX=" ];
 
