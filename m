From: "Alex Good" <alex.good@mypulse.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wrapProgram for phpdbg in pkgs.php*
Date: Mon, 16 Nov 2020 16:37:24 +0000
Message-ID: <103976.patch.68761cb0160e@nixpkgs.nixlore.dev>
In-Reply-To: <103976@nixpkgs.nixlore.dev>
References: <103976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103976/commits/68761cb0160e7bd49dea2689ba114b3dabf20f62
X-GitHub-Login: alexjg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/php/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
index efd9441e9092..3730a61a1ea0 100644
--- a/pkgs/development/interpreters/php/default.nix
+++ b/pkgs/development/interpreters/php/default.nix
@@ -126,6 +126,10 @@ let
                   if test -e $out/bin/php-fpm; then
                     wrapProgram $out/bin/php-fpm --set PHP_INI_SCAN_DIR $out/lib
                   fi
+
+                  if test -e $out/bin/phpdbg; then
+                    wrapProgram $out/bin/phpdbg --set PHP_INI_SCAN_DIR $out/lib
+                  fi
                 '';
               };
             in
