From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cascadia-code: 1911.21 -> 2005.15
Date: Wed, 29 Jul 2020 05:39:17 +0000
Message-ID: <94147.patch.9e96c714b1d9@nixpkgs.nixlore.dev>
In-Reply-To: <94147@nixpkgs.nixlore.dev>
References: <94147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94147/commits/9e96c714b1d9c7f90b79e6398ef873b84ce1cdb9
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now with OTF variants as well, all released in single zip.

https://github.com/microsoft/cascadia-code/releases/tag/v2004.30
https://github.com/microsoft/cascadia-code/releases/tag/v2005.15
---
 pkgs/data/fonts/cascadia-code/default.nix | 41 +++++------------------
 1 file changed, 9 insertions(+), 32 deletions(-)

diff --git a/pkgs/data/fonts/cascadia-code/default.nix b/pkgs/data/fonts/cascadia-code/default.nix
index 56894f920954..16d12242c83d 100644
--- a/pkgs/data/fonts/cascadia-code/default.nix
+++ b/pkgs/data/fonts/cascadia-code/default.nix
@@ -1,43 +1,20 @@
-{ stdenv, fetchurl }:
+{ stdenv, fetchzip }:
 
 stdenv.mkDerivation rec {
   pname = "cascadia-code";
-  version = "1911.21";
+  version = "2005.15";
 
-  srcs = [
-    (fetchurl {
-      url = "https://github.com/microsoft/cascadia-code/releases/download/v${version}/Cascadia.ttf";
-      sha256 = "1m5ymbngjg3n1g3p6vhcq7d825bwwln9afih651ar3jn7j9njnyg";
-     })
-    (fetchurl {
-      url = "https://github.com/microsoft/cascadia-code/releases/download/v${version}/CascadiaMono.ttf";
-      sha256 = "0vkhm6rhspzd1iayxrzaag099wsc94azfqa3ips7f4x9s8fmbp80";
-    })
-    (fetchurl {
-      url = "https://github.com/microsoft/cascadia-code/releases/download/v${version}/CascadiaMonoPL.ttf";
-      sha256 = "0xxqd8m2ydn97jngp1a3ik1mzpjbm65pfq02a82gfbbvajq5d673";
-    })
-    (fetchurl {
-      url = "https://github.com/microsoft/cascadia-code/releases/download/v${version}/CascadiaPL.ttf";
-      sha256 = "1s83c9flvifd05nbhnk8knwnik7p621sr7i94smknigc7d72wqav";
-    })
-  ];
-
-  unpackCmd = ''
-    ttfName=$(basename $(stripHash $curSrc))
-    cp $curSrc ./$ttfName
-  '';
-
-  sourceRoot = ".";
+  src = fetchzip {
+    url = "https://github.com/microsoft/cascadia-code/releases/download/v${version}/CascadiaCode_${version}.zip";
+    sha256 = "0wm8lqhgkz691w6ai6r45c7199p7bpr00rm8nz4ynafrb15fgm6v";
+    stripRoot = false;
+  };
 
   installPhase = ''
-    install -Dm444 -t $out/share/fonts/truetype *.ttf
+    install -Dm444 -t $out/share/fonts/truetype ttf/*.ttf
+    install -Dm444 -t $out/share/fonts/opentype otf/*.otf
   '';
 
-  outputHashAlgo = "sha256";
-  outputHashMode = "recursive";
-  outputHash = "1gkjs7qa409r4ykdy4ik8i0c3z49hzpklw6kyijhhifhyyyzhz4h";
-
   meta = with stdenv.lib; {
     description = "Monospaced font that includes programming ligatures and is designed to enhance the modern look and feel of the Windows Terminal";
     homepage = "https://github.com/microsoft/cascadia-code";
