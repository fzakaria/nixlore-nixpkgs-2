From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] endgame-singularity: add option to disable the default music pack
Date: Sun, 05 Jul 2020 15:50:30 +0000
Message-ID: <92346.patch.c823b4c37459@nixpkgs.nixlore.dev>
In-Reply-To: <92346@nixpkgs.nixlore.dev>
References: <92346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92346/commits/c823b4c374599508b3c95b3357da03e9f51f3221
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's the heaviest part of the game. People may not want to have it take
space or may want to use their own music.
---
 pkgs/games/endgame-singularity/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/games/endgame-singularity/default.nix b/pkgs/games/endgame-singularity/default.nix
index c6355d05fa1f..4e855dbd053f 100644
--- a/pkgs/games/endgame-singularity/default.nix
+++ b/pkgs/games/endgame-singularity/default.nix
@@ -3,6 +3,7 @@
 , fetchFromGitHub
 , unzip
 , python3
+, enableDefaultMusicPack ? true
 }:
 
 python3.pkgs.buildPythonApplication rec {
@@ -16,18 +17,19 @@ python3.pkgs.buildPythonApplication rec {
       rev = "v${version}";
       sha256 = "0ndrnxwii8lag6vrjpwpf5n36hhv223bb46d431l9gsigbizv0hl";
     })
-    (fetchurl {
+  ] ++ stdenv.lib.optional enableDefaultMusicPack (
+    fetchurl {
       url = "http://www.emhsoft.com/singularity/endgame-singularity-music-007.zip";
       sha256 = "0vf2qaf66jh56728pq1zbnw50yckjz6pf6c6qw6dl7vk60kkqnpb";
-    })
-  ];
+    }
+  );
   sourceRoot = "source";
 
   nativeBuildInputs = [ unzip ]; # The music is zipped
   propagatedBuildInputs = with python3.pkgs; [ pygame numpy polib ];
 
   # Add the music
-  postInstall = ''
+  postInstall = stdenv.lib.optionalString enableDefaultMusicPack ''
     cp -R "../endgame-singularity-music-007" \
           "$(echo $out/lib/python*/site-packages/singularity)/music"
           # ↑ we cannot glob on [...]/music, it doesn't exist yet
