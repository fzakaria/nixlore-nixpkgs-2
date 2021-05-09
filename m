From: "Zach" <zach@hipcreativeinc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] add comments to build-mix.nix
Date: Sun, 09 May 2021 19:10:48 +0000
Message-ID: <122374.patch.ffbdd8a2c2ec@nixpkgs.nixlore.dev>
In-Reply-To: <122374@nixpkgs.nixlore.dev>
References: <122374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122374/commits/ffbdd8a2c2ec769c318b74b605259052cdd33dcd
X-GitHub-Login: ydlr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/beam-modules/build-mix.nix | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/beam-modules/build-mix.nix b/pkgs/development/beam-modules/build-mix.nix
index 107ceac489b5..3627eef40c98 100644
--- a/pkgs/development/beam-modules/build-mix.nix
+++ b/pkgs/development/beam-modules/build-mix.nix
@@ -33,6 +33,8 @@ let
     # stripping does not have any effect on beam files
     dontStrip = true;
 
+    # add to ERL_LIBS so other modules can find at runtime.
+    # http://erlang.org/doc/man/code.html#code-path
     setupHook = attrs.setupHook or
       writeText "setupHook.sh" ''
       addToSearchPath ERL_LIBS "$1/lib/erlang/lib"
@@ -50,8 +52,15 @@ let
       do
         for dir in $(ls $lib)
         do
+          # Strip version number for directory name if it exists, so naming of
+          # all libs matches what mix's expectation.
           dest=$(echo "$dir" | cut -d '-' -f1)
+
           [[ $MIX_DEBUG -eq 1 ]] && echo "Linking $lib/$dir to _build/$MIX_ENV/lib/$dest"
+
+          # Symlink libs to _build so that mix can find them when compiling.
+          # This is what allows mix to compile the package without searching
+          # for dependencies over the network.
           ln -s $lib/$dir _build/$MIX_ENV/lib/$dest
         done
       done <<< "$ERL_LIBS:"
@@ -69,15 +78,20 @@ let
 
     installPhase = attrs.installPhase or ''
       runHook preInstall
+
+      # Some packages will use _build/shared instead of honoring the $MIX_ENV
+      # variable.
       if [ -d "_build/shared" ]; then
         MIX_ENV=shared
       fi
+
+      # This uses the install path convention established by nixpkgs maintainers
+      # for all beam packages. There is no magic here.
       mkdir -p "$out/lib/erlang/lib/${name}-${version}"
       for reldir in src ebin priv include; do
         fd="_build/$MIX_ENV/lib/${name}/$reldir"
         [ -d "$fd" ] || continue
         cp -Hrt "$out/lib/erlang/lib/${name}-${version}" "$fd"
-        success=1
       done
       runHook postInstall
     '';
