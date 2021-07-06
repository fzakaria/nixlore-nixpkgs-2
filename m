From: "Felix Andreas" <felix.andreas95@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] Update pkgs/applications/audio/zrythm/default.nix
Date: Tue, 06 Jul 2021 16:02:16 +0000
Message-ID: <129457.patch.bdde914e990b@nixpkgs.nixlore.dev>
In-Reply-To: <129457@nixpkgs.nixlore.dev>
References: <129457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129457/commits/bdde914e990b33c3cc42891562af8654ba85bb72
X-GitHub-Login: felix-andreas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/audio/zrythm/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/audio/zrythm/default.nix b/pkgs/applications/audio/zrythm/default.nix
index ca62314d70c0..307ba565f932 100644
--- a/pkgs/applications/audio/zrythm/default.nix
+++ b/pkgs/applications/audio/zrythm/default.nix
@@ -135,11 +135,9 @@ stdenv.mkDerivation rec {
   '';
 
   postPatch = ''
-    patchShebangs ext/sh-manpage-completions/run.sh
-    patchShebangs scripts/generic_guile_wrap.sh
-    chmod +x scripts/meson-post-install.sh # patchShebangs only works on executable files
-    patchShebangs scripts/meson-post-install.sh
-    patchShebangs tools/check_have_unlimited_memlock.sh
+    chmod +x scripts/meson-post-install.sh
+    patchShebangs ext/sh-manpage-completions/run.sh scripts/generic_guile_wrap.sh \
+      scripts/meson-post-install.sh tools/check_have_unlimited_memlock.sh
   '';
 
   meta = with lib; {
