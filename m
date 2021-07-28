From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mix-release: add ERL_LIBS paths to _build dir
Date: Wed, 28 Jul 2021 04:37:45 +0000
Message-ID: <131769.patch.4dd2c465b55c@nixpkgs.nixlore.dev>
In-Reply-To: <131769@nixpkgs.nixlore.dev>
References: <131769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131769/commits/4dd2c465b55c4487c884ffb0ad4b528954b21d57
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/beam-modules/mix-release.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/development/beam-modules/mix-release.nix b/pkgs/development/beam-modules/mix-release.nix
index 80e8721302e8..d9eea7c3b6f3 100644
--- a/pkgs/development/beam-modules/mix-release.nix
+++ b/pkgs/development/beam-modules/mix-release.nix
@@ -58,6 +58,20 @@ stdenv.mkDerivation (overridable // {
   configurePhase = attrs.configurePhase or ''
     runHook preConfigure
 
+    mkdir -p _build/$MIX_ENV/lib
+    while read -d ':' lib; do
+      for dir in $lib/*; do
+        # Strip version number for directory name if it exists, so naming of
+        # all libs matches what mix's expectation.
+        dest=$(basename $dir | cut -d '-' -f1)
+        echo "Linking $dir to _build/$MIX_ENV/lib/$dest"
+        # Symlink libs to _build so that mix can find them when compiling.
+        # This is what allows mix to compile the package without searching
+        # for dependencies over the network.
+        ln -s $dir _build/$MIX_ENV/lib/$dest
+      done
+    done <<< "$ERL_LIBS:"
+
     # this is needed for projects that have a specific compile step
     # the dependency needs to be compiled in order for the task
     # to be available
