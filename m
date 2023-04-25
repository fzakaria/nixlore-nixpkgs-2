From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] cmark-gfm: remove outdated substituteInPlace
Date: Tue, 25 Apr 2023 17:48:43 +0000
Message-ID: <228168.patch.cb17b017c917@nixpkgs.nixlore.dev>
In-Reply-To: <228168@nixpkgs.nixlore.dev>
References: <228168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228168/commits/cb17b017c917935ea6603eee49bc912872ef80ab
X-GitHub-Login: virusdave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream already merged the patch.

(cherry picked from commit 1256c8670da0ca740224d77f5570c767ea84e26a)
---
 pkgs/development/libraries/cmark-gfm/default.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/development/libraries/cmark-gfm/default.nix b/pkgs/development/libraries/cmark-gfm/default.nix
index c2f218f9db2c..175b3ee7aeff 100644
--- a/pkgs/development/libraries/cmark-gfm/default.nix
+++ b/pkgs/development/libraries/cmark-gfm/default.nix
@@ -14,12 +14,6 @@ stdenv.mkDerivation rec {
 
   doCheck = true;
 
-  # remove when https://github.com/github/cmark-gfm/pull/248 merged and released
-  postInstall = ''
-    substituteInPlace $out/include/cmark-gfm-core-extensions.h \
-    --replace '#include "config.h"' '#include <stdbool.h>'
-  '';
-
   meta = with lib; {
     description = "GitHub's fork of cmark, a CommonMark parsing and rendering library and program in C";
     homepage = "https://github.com/github/cmark-gfm";
