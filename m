From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] libelf: use autoreconfHook for NetBSD cross
Date: Thu, 26 Jan 2023 14:15:48 +0000
Message-ID: <212785.patch.32a79cb150f2@nixpkgs.nixlore.dev>
In-Reply-To: <212785@nixpkgs.nixlore.dev>
References: <212785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212785/commits/32a79cb150f2da0d7b3d12869651d5a3e60f0c71
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was a precedence mistake when I added this conditional — the ++
that adds autoreconfHook only took effect in the else branch.

Fixes: fc04308b0ad ("libelf: fix build on NetBSD")
---
 pkgs/development/libraries/libelf/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libelf/default.nix b/pkgs/development/libraries/libelf/default.nix
index 07873f4197e3..fd3679aa8f63 100644
--- a/pkgs/development/libraries/libelf/default.nix
+++ b/pkgs/development/libraries/libelf/default.nix
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
 
   strictDeps = true;
   nativeBuildInputs =
-    if stdenv.hostPlatform.isNetBSD then [ netbsd.gencat ] else [ gettext ]
+    (if stdenv.hostPlatform.isNetBSD then [ netbsd.gencat ] else [ gettext ])
        # Need to regenerate configure script with newer version in order to pass
        # "mr_cv_target_elf=yes", but `autoreconfHook` brings in `makeWrapper`
        # which doesn't work with the bootstrapTools bash, so can only do this
