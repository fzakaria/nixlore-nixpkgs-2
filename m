From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] keen4: Quote variable references
Date: Fri, 19 Nov 2021 11:01:16 +0000
Message-ID: <146610.patch.f367033a8784@nixpkgs.nixlore.dev>
In-Reply-To: <146610@nixpkgs.nixlore.dev>
References: <146610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146610/commits/f367033a8784261b8317576e3a1977035ccdea63
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ShellCheck SC2086.
---
 pkgs/games/keen4/builder.sh | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/games/keen4/builder.sh b/pkgs/games/keen4/builder.sh
index b5864b8392f5..3c9a1e9eb2d2 100644
--- a/pkgs/games/keen4/builder.sh
+++ b/pkgs/games/keen4/builder.sh
@@ -1,10 +1,11 @@
-source $stdenv/setup
 
-mkdir -p $out/share/keen4
-unzip -j $dist -d $out/share/keen4
+source "$stdenv"/setup
 
-mkdir -p $out/bin
-cat > $out/bin/keen4 <<EOF
+mkdir -p "$out"/share/keen4
+unzip -j "$dist" -d "$out"/share/keen4
+
+mkdir -p "$out"/bin
+cat > "$out"/bin/keen4 <<EOF
 #! $SHELL -e
 if test -z "\$HOME"; then
     echo "HOME directory not set"
@@ -17,9 +18,9 @@ fi
 mkdir -p \$HOME/.keen4
 cd \$HOME/.keen4
 
-ln -sf $out/share/keen4/* .
+ln -sf "$out"/share/keen4/* .
 
-$dosbox/bin/dosbox ./KEEN4E.EXE -fullscreen -exit || true
+"$dosbox"/bin/dosbox ./KEEN4E.EXE -fullscreen -exit || true
 
 # Cleanup the symlinks.
 for i in *; do
@@ -28,4 +29,4 @@ for i in *; do
     fi
 done
 EOF
-chmod +x $out/bin/keen4
+chmod +x "$out"/bin/keen4
