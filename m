From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ebook_tools: fix cross
Date: Tue, 28 Feb 2023 11:00:13 +0000
Message-ID: <218787.patch.830eae2ac83f@nixpkgs.nixlore.dev>
In-Reply-To: <218787@nixpkgs.nixlore.dev>
References: <218787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218787/commits/830eae2ac83f8e20b52498b60023f17ba2ec275e
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't seem to be necessary any more, and isn't cross-friendly.
---
 pkgs/tools/text/ebook-tools/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/tools/text/ebook-tools/default.nix b/pkgs/tools/text/ebook-tools/default.nix
index 1a46110e2a42..5efdb69fe453 100644
--- a/pkgs/tools/text/ebook-tools/default.nix
+++ b/pkgs/tools/text/ebook-tools/default.nix
@@ -12,11 +12,6 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ cmake pkg-config ];
   buildInputs = [ libxml2 libzip ];
 
-  preConfigure =
-    ''
-      NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE $(pkg-config --cflags libzip)"
-    '';
-
   meta = with lib; {
     homepage = "http://ebook-tools.sourceforge.net";
     description = "Tools and library for dealing with various ebook file formats";
