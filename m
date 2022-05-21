From: "Gabriel Ebner" <gebner@gebner.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beets: correctly ignore tests
Date: Sat, 21 May 2022 14:39:42 +0000
Message-ID: <173892.patch.e2ae9005abe7@nixpkgs.nixlore.dev>
In-Reply-To: <173892@nixpkgs.nixlore.dev>
References: <173892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173892/commits/e2ae9005abe738fc01dbbc2278d0086b36c9ee62
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the beetsPackages.beets-minimal build.
---
 pkgs/tools/audio/beets/common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/audio/beets/common.nix b/pkgs/tools/audio/beets/common.nix
index 3c7ad800c3b7..d5883f3cdbd1 100644
--- a/pkgs/tools/audio/beets/common.nix
+++ b/pkgs/tools/audio/beets/common.nix
@@ -126,7 +126,7 @@ python3Packages.buildPythonApplication rec {
     eval "disabledTestPaths=($disabledTestPaths)"
     for path in ''${disabledTestPaths[@]}; do
       if [ -e "$path" ]; then
-        args+=" --ignore \"$path\""
+        args+=" --ignore $path"
       else
         echo "Skipping non-existent test path '$path'"
       fi
