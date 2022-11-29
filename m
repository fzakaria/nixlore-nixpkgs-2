From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] smartmontools: remove unneeded inetutils
Date: Tue, 29 Nov 2022 14:29:04 +0000
Message-ID: <203612.patch.e01e2d397804@nixpkgs.nixlore.dev>
In-Reply-To: <203612@nixpkgs.nixlore.dev>
References: <203612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203612/commits/e01e2d3978046735926ba41088f038d7b7ad6552
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was only needed for 'hostname', which is now provided by the
'hostname' package, which has smaller storage footprint.
---
 pkgs/tools/system/smartmontools/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/tools/system/smartmontools/default.nix b/pkgs/tools/system/smartmontools/default.nix
index c1749030d6dd..a54c85bdaf92 100644
--- a/pkgs/tools/system/smartmontools/default.nix
+++ b/pkgs/tools/system/smartmontools/default.nix
@@ -6,7 +6,6 @@
 , gnused
 , hostname
 , mailutils
-, inetutils
 , IOKit
 , ApplicationServices
 }:
@@ -19,7 +18,7 @@ let
     sha256 = "sha256-0dtLev4JjeHsS259+qOgg19rz4yjkeX4D3ooUgS4RTI=";
     name = "smartmontools-drivedb.h";
   };
-  scriptPath = lib.makeBinPath ([ gnused hostname ] ++ lib.optionals enableMail [ inetutils mailutils ]);
+  scriptPath = lib.makeBinPath ([ gnused hostname ] ++ lib.optionals enableMail [ mailutils ]);
 
 in
 stdenv.mkDerivation rec {
