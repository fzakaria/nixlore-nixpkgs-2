From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] tela-icon-theme: skip patchelf and symlink rewrite steps
Date: Sun, 02 May 2021 20:20:44 +0000
Message-ID: <121534.patch.6f55db13eb74@nixpkgs.nixlore.dev>
In-Reply-To: <121534@nixpkgs.nixlore.dev>
References: <121534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121534/commits/6f55db13eb745068766ac34f843590d39701735e
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* We don't have any ELFs to patch.
* Scanning all the symlinks is slow, and jdupes already makes them
  relative anyway.
---
 pkgs/data/icons/tela-icon-theme/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/data/icons/tela-icon-theme/default.nix b/pkgs/data/icons/tela-icon-theme/default.nix
index 23e56e6107cc..c3bed509ed99 100644
--- a/pkgs/data/icons/tela-icon-theme/default.nix
+++ b/pkgs/data/icons/tela-icon-theme/default.nix
@@ -17,6 +17,10 @@ stdenv.mkDerivation rec {
 
   dontDropIconThemeCache = true;
 
+  # These fixup steps are slow and unnecessary.
+  dontPatchELF = true;
+  dontRewriteSymlinks = true;
+
   installPhase = ''
     runHook preInstall
 
