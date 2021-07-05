From: "Kim Lindberger" <kim.lindberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 064/100] Revert "[21.05] php/generic: Allow to extend PHP_INI_SCAN_DIR"
Date: Mon, 05 Jul 2021 18:31:01 +0000
Message-ID: <129356.patch.65a1707f2585@nixpkgs.nixlore.dev>
In-Reply-To: <129356@nixpkgs.nixlore.dev>
References: <129356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129356/commits/65a1707f258595bf0b64e06be87b551b1af8d9c3
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/php/generic.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/php/generic.nix b/pkgs/development/interpreters/php/generic.nix
index 46ca2e6ebdaf..13fd811c4ea8 100644
--- a/pkgs/development/interpreters/php/generic.nix
+++ b/pkgs/development/interpreters/php/generic.nix
@@ -125,15 +125,15 @@ let
                   ln -s ${extraInit} $out/lib/php.ini
 
                   if test -e $out/bin/php; then
-                    wrapProgram $out/bin/php --prefix PHP_INI_SCAN_DIR : $out/lib
+                    wrapProgram $out/bin/php --set PHP_INI_SCAN_DIR $out/lib
                   fi
 
                   if test -e $out/bin/php-fpm; then
-                    wrapProgram $out/bin/php-fpm --prefix PHP_INI_SCAN_DIR : $out/lib
+                    wrapProgram $out/bin/php-fpm --set PHP_INI_SCAN_DIR $out/lib
                   fi
 
                   if test -e $out/bin/phpdbg; then
-                    wrapProgram $out/bin/phpdbg --prefix PHP_INI_SCAN_DIR : $out/lib
+                    wrapProgram $out/bin/phpdbg --set PHP_INI_SCAN_DIR $out/lib
                   fi
                 '';
               };
