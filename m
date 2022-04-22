From: "Shyim" <6224096+shyim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] php: fix extensions on php-cgi
Date: Fri, 22 Apr 2022 08:17:46 +0000
Message-ID: <169728.patch.8fb8ccb179f3@nixpkgs.nixlore.dev>
In-Reply-To: <169728@nixpkgs.nixlore.dev>
References: <169728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169728/commits/8fb8ccb179f32e61f6243cce4d0109a18a06cc2c
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/php/generic.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/interpreters/php/generic.nix b/pkgs/development/interpreters/php/generic.nix
index bf2ff11158ec..18731eda8413 100644
--- a/pkgs/development/interpreters/php/generic.nix
+++ b/pkgs/development/interpreters/php/generic.nix
@@ -176,6 +176,10 @@ let
               if test -e $out/bin/phpdbg; then
                 wrapProgram $out/bin/phpdbg --set PHP_INI_SCAN_DIR $out/lib
               fi
+              
+              if test -e $out/bin/php-cgi; then
+                wrapProgram $out/bin/php-cgi --set PHP_INI_SCAN_DIR $out/lib
+              fi
             '';
           };
         in
