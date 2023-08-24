From: "Lennon Day-Reynolds" <lennon@rcoder.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] update zt1 from 1.10.6 -> 1.12.0 and remove obsolete iproute2 dependency (which should help darwin compat)
Date: Thu, 24 Aug 2023 03:46:28 +0000
Message-ID: <251086.patch.3434a2dde01f@nixpkgs.nixlore.dev>
In-Reply-To: <251086@nixpkgs.nixlore.dev>
References: <251086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251086/commits/3434a2dde01ff31f834fcf5ba328baf3d2c889a1
X-GitHub-Login: rcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/zerotierone/default.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/networking/zerotierone/default.nix b/pkgs/tools/networking/zerotierone/default.nix
index c761d887e35d9..a0ed869886d56 100644
--- a/pkgs/tools/networking/zerotierone/default.nix
+++ b/pkgs/tools/networking/zerotierone/default.nix
@@ -2,10 +2,8 @@
 , stdenv
 , rustPlatform
 , fetchFromGitHub
-
 , buildPackages
 , cargo
-, iproute2
 , lzo
 , openssl
 , pkg-config
@@ -16,13 +14,13 @@
 
 let
   pname = "zerotierone";
-  version = "1.10.6";
+  version = "1.12.0";
 
   src = fetchFromGitHub {
     owner = "zerotier";
     repo = "ZeroTierOne";
     rev = version;
-    sha256 = "sha256-mapFKeF+8jMGkxSuHaw5oUdTdSQgAdxEwF/S6iyVLbY=";
+    sha256 = "sha256-O1KRclWyLu23cbnz97CDExmE3Gv8yaK8IoFKM2Ix4y0=";
   };
 
 in stdenv.mkDerivation {
@@ -62,8 +60,6 @@ in stdenv.mkDerivation {
     lzo
     openssl
     zlib
-  ] ++ lib.optional stdenv.isLinux [
-    iproute2
   ];
 
   enableParallelBuilding = true;
