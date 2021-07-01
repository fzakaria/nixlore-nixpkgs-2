From: "Serhii Zhuravel" <1804871+dxops@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] Allow to extend PHP_INI_SCAN_DIR
Date: Thu, 01 Jul 2021 06:22:14 +0000
Message-ID: <128850.patch.c46cf1c4e6b5@nixpkgs.nixlore.dev>
In-Reply-To: <128850@nixpkgs.nixlore.dev>
References: <128850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128850/commits/c46cf1c4e6b58870c2531f13ddb1334d1a818946
X-GitHub-Login: heisenberg33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #109383
Master 9fb4d19c2ec8d86439457e4cc10bc12becdc7268
---
 pkgs/development/interpreters/php/generic.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/php/generic.nix b/pkgs/development/interpreters/php/generic.nix
index 13fd811c4ea8..46ca2e6ebdaf 100644
--- a/pkgs/development/interpreters/php/generic.nix
+++ b/pkgs/development/interpreters/php/generic.nix
@@ -125,15 +125,15 @@ let
                   ln -s ${extraInit} $out/lib/php.ini
 
                   if test -e $out/bin/php; then
-                    wrapProgram $out/bin/php --set PHP_INI_SCAN_DIR $out/lib
+                    wrapProgram $out/bin/php --prefix PHP_INI_SCAN_DIR : $out/lib
                   fi
 
                   if test -e $out/bin/php-fpm; then
-                    wrapProgram $out/bin/php-fpm --set PHP_INI_SCAN_DIR $out/lib
+                    wrapProgram $out/bin/php-fpm --prefix PHP_INI_SCAN_DIR : $out/lib
                   fi
 
                   if test -e $out/bin/phpdbg; then
-                    wrapProgram $out/bin/phpdbg --set PHP_INI_SCAN_DIR $out/lib
+                    wrapProgram $out/bin/phpdbg --prefix PHP_INI_SCAN_DIR : $out/lib
                   fi
                 '';
               };
