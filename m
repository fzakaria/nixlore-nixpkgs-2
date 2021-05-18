From: "talyz" <kim.lindberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] php.buildEnv: Provide a `dev` output with utilities pointing to us
Date: Tue, 18 May 2021 15:46:23 +0000
Message-ID: <123535.patch.4f1cd0732e6e@nixpkgs.nixlore.dev>
In-Reply-To: <123535@nixpkgs.nixlore.dev>
References: <123535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123535/commits/4f1cd0732e6eebce0593ea647f6ad766d31de224
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Create a customized `dev` output where the binaries provided point to
the wrapper, rather than the unwrapped php build.
---
 pkgs/development/interpreters/php/generic.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/development/interpreters/php/generic.nix b/pkgs/development/interpreters/php/generic.nix
index 13fd811c4ea8..fcb7ea0f1f8e 100644
--- a/pkgs/development/interpreters/php/generic.nix
+++ b/pkgs/development/interpreters/php/generic.nix
@@ -121,6 +121,7 @@ let
                   };
                 };
                 paths = [ php ];
+                outputs = [ "out" "dev" ];
                 postBuild = ''
                   ln -s ${extraInit} $out/lib/php.ini
 
@@ -135,6 +136,18 @@ let
                   if test -e $out/bin/phpdbg; then
                     wrapProgram $out/bin/phpdbg --set PHP_INI_SCAN_DIR $out/lib
                   fi
+
+                  for i in php-config phpize; do
+                    target=$dev/bin/$i
+                    if test -e $target; then
+                      bin="$(readlink -f $target)"
+                      rm $target
+                      cp $bin $target
+                      substituteInPlace $target \
+                        --replace '${php}' "$out" \
+                        --replace '${php.dev}' "$dev"
+                    fi
+                  done
                 '';
               };
             in
