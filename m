From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fluidsynth: revert "move headers out to "dev" output, mans to "man""
Date: Mon, 10 Jul 2023 11:40:49 +0000
Message-ID: <242635.patch.69deec32da08@nixpkgs.nixlore.dev>
In-Reply-To: <242635@nixpkgs.nixlore.dev>
References: <242635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242635/commits/69deec32da0819ae10d8aca7d769e64bdec039d1
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 22e6b372f22b3271663e75ae43cd020bcede24cf.

In https://github.com/NixOS/nixpkgs/issues/242623 OPNA2608 noticed that
import path points to .dev output instead of .out output. I'm not sure
if it's unintended as AFAIU `IMPORT_PATH` is about import stub
libraries.

Let's revert it for now and sort out the fallout later.
---
 pkgs/applications/audio/fluidsynth/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/audio/fluidsynth/default.nix b/pkgs/applications/audio/fluidsynth/default.nix
index 41ee34847a84..a49b683363b8 100644
--- a/pkgs/applications/audio/fluidsynth/default.nix
+++ b/pkgs/applications/audio/fluidsynth/default.nix
@@ -14,8 +14,6 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-BSJu3jB7b5G2ThXBUHUNnBGl55EXe3nIzdBdgfOWDSM=";
   };
 
-  outputs = [ "out" "dev" "man" ];
-
   nativeBuildInputs = [ buildPackages.stdenv.cc pkg-config cmake ];
 
   buildInputs = [ glib libsndfile libjack2 ]
