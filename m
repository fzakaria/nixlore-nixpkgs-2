From: =?utf-8?q?Cyryl_P=C5=82otnicki?= <cyplo@cyplo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cmark-gfm: fix includes
Date: Sun, 27 Feb 2022 20:56:20 +0000
Message-ID: <162118.patch.169ba823d937@nixpkgs.nixlore.dev>
In-Reply-To: <162118@nixpkgs.nixlore.dev>
References: <162118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162118/commits/169ba823d9379e6adec8ff703adb43be5b4e4659
X-GitHub-Login: cyplo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix includes to remove a reference to package-private file.
---
 pkgs/development/libraries/cmark-gfm/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/libraries/cmark-gfm/default.nix b/pkgs/development/libraries/cmark-gfm/default.nix
index b25688acfa15..7641b6043ef8 100644
--- a/pkgs/development/libraries/cmark-gfm/default.nix
+++ b/pkgs/development/libraries/cmark-gfm/default.nix
@@ -14,6 +14,12 @@ stdenv.mkDerivation rec {
   # tests load the library dynamically which for unknown reason failed
   doCheck = false;
 
+  # remove when https://github.com/github/cmark-gfm/pull/248 merged and released
+  postInstall = ''
+    substituteInPlace $out/include/cmark-gfm-core-extensions.h \
+    --replace '#include "config.h"' '#include <stdbool.h>'
+  '';
+
   meta = with lib; {
     description = "GitHub's fork of cmark, a CommonMark parsing and rendering library and program in C";
     homepage = "https://github.com/github/cmark-gfm";
