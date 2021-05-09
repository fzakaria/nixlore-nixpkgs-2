From: "Zach" <zach@hipcreativeinc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] remove unneeded configurePhase
Date: Sun, 09 May 2021 19:10:49 +0000
Message-ID: <122374.patch.bf454406c567@nixpkgs.nixlore.dev>
In-Reply-To: <122374@nixpkgs.nixlore.dev>
References: <122374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122374/commits/bf454406c567d74cd59be922167ebcdc68121f58
X-GitHub-Login: ydlr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/beam-modules/build-mix.nix | 25 ---------------------
 1 file changed, 25 deletions(-)

diff --git a/pkgs/development/beam-modules/build-mix.nix b/pkgs/development/beam-modules/build-mix.nix
index 3627eef40c98..d518b2fe285c 100644
--- a/pkgs/development/beam-modules/build-mix.nix
+++ b/pkgs/development/beam-modules/build-mix.nix
@@ -43,31 +43,6 @@ let
     buildInputs = buildInputs ++ [ elixir hex ];
     propagatedBuildInputs = propagatedBuildInputs ++ beamDeps;
 
-    configurePhase = attrs.configurePhase or ''
-      runHook preConfigure
-
-      mkdir -p _build/$MIX_ENV/lib
-
-      while read -d ':' lib
-      do
-        for dir in $(ls $lib)
-        do
-          # Strip version number for directory name if it exists, so naming of
-          # all libs matches what mix's expectation.
-          dest=$(echo "$dir" | cut -d '-' -f1)
-
-          [[ $MIX_DEBUG -eq 1 ]] && echo "Linking $lib/$dir to _build/$MIX_ENV/lib/$dest"
-
-          # Symlink libs to _build so that mix can find them when compiling.
-          # This is what allows mix to compile the package without searching
-          # for dependencies over the network.
-          ln -s $lib/$dir _build/$MIX_ENV/lib/$dest
-        done
-      done <<< "$ERL_LIBS:"
-
-      runHook postConfigure
-    '';
-
     buildPhase = attrs.buildPhase or ''
       runHook preBuild
       export HEX_HOME="$TEMPDIR/hex"
