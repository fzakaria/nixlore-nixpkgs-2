From: "Damien Cassou" <damien@cassou.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iosevka: Fix build phase not to print progress messages
Date: Tue, 28 Jun 2022 06:14:00 +0000
Message-ID: <179411.patch.c9c10940da77@nixpkgs.nixlore.dev>
In-Reply-To: <179411@nixpkgs.nixlore.dev>
References: <179411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179411/commits/c9c10940da779db387b8d6326c8c0bee598a0a87
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My commit below removed a `> /dev/null` from fonts/iosevka/default.nix
by mistake.

  89d24b58b25cc5778eeeccfb82cb024fa08edbac
  Author:      Damien Cassou <damien@cassou.me>
  AuthorDate:  Mon Jun 6 18:26:06 2022 +0200

  iosevka-comfy: init at 0.1.0
---
 pkgs/data/fonts/iosevka/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/data/fonts/iosevka/default.nix b/pkgs/data/fonts/iosevka/default.nix
index 3fd04906ff44..c145aad8d7d7 100644
--- a/pkgs/data/fonts/iosevka/default.nix
+++ b/pkgs/data/fonts/iosevka/default.nix
@@ -101,7 +101,7 @@ stdenv.mkDerivation rec {
   buildPhase = ''
     export HOME=$TMPDIR
     runHook preBuild
-    npm run build --no-update-notifier -- --jCmd=$NIX_BUILD_CORES ttf::$pname
+    npm run build --no-update-notifier -- --jCmd=$NIX_BUILD_CORES ttf::$pname >/dev/null
     runHook postBuild
   '';
 
