From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zathura: move texlive to nativeBuildInputs
Date: Wed, 05 Apr 2023 23:12:21 +0000
Message-ID: <224902.patch.c69ec51de12f@nixpkgs.nixlore.dev>
In-Reply-To: <224902@nixpkgs.nixlore.dev>
References: <224902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224902/commits/c69ec51de12f3da218d94e6ec464f38cf1e6ab4d
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Texlive is used at build-time, not run-time.
---
 pkgs/applications/misc/zathura/core/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/zathura/core/default.nix b/pkgs/applications/misc/zathura/core/default.nix
index 84015ba4a3fc..4a33a76f7f73 100644
--- a/pkgs/applications/misc/zathura/core/default.nix
+++ b/pkgs/applications/misc/zathura/core/default.nix
@@ -31,11 +31,11 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     meson ninja pkg-config desktop-file-utils python3.pkgs.sphinx
     gettext wrapGAppsHook libxml2 check appstream-glib
+    texlive.bin.core
   ];
 
   buildInputs = [
     gtk girara libintl sqlite glib file librsvg
-    texlive.bin.core
   ] ++ lib.optional stdenv.isLinux libseccomp
     ++ lib.optional stdenv.isDarwin gtk-mac-integration;
 
