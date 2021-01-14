From: "Mikolaj Galkowski" <mikolaj.galkowski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unityhub: add mising icu and clang libraries
Date: Thu, 14 Jan 2021 23:57:27 +0000
Message-ID: <109413.patch.4b584cf9458f@nixpkgs.nixlore.dev>
In-Reply-To: <109413@nixpkgs.nixlore.dev>
References: <109413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109413/commits/4b584cf9458fb4a2e0a10c5734bd8402634d55a3
X-GitHub-Login: tesq0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compilation of c# scripts with L2CPP for would fail, due to
missing icu and clang libs
---
 pkgs/development/tools/unityhub/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/unityhub/default.nix b/pkgs/development/tools/unityhub/default.nix
index baa89a33ad91..9a2c1d72caa3 100644
--- a/pkgs/development/tools/unityhub/default.nix
+++ b/pkgs/development/tools/unityhub/default.nix
@@ -13,7 +13,7 @@ in appimageTools.wrapType2 rec {
     libX11 libXcursor libXdamage libXfixes libXrender libXi
     libXcomposite libXext libXrandr libXtst libSM libICE libxcb
 
-    libselinux pciutils libpulseaudio libxml2
+    libselinux pciutils libpulseaudio libxml2 icu clang
   ]);
 
   profile = ''
