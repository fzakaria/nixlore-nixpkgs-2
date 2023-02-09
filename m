From: "Matt Polzin" <mpolzin@workwithopal.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Remove runtime references in gem makefile logs.
Date: Thu, 09 Feb 2023 22:20:31 +0000
Message-ID: <215582.patch.107e701c69c2@nixpkgs.nixlore.dev>
In-Reply-To: <215582@nixpkgs.nixlore.dev>
References: <215582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215582/commits/107e701c69c21e413fc9f23307821149429deeef
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/ruby/default.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
index 62ffcb930b39..13474b8f351a 100644
--- a/pkgs/development/interpreters/ruby/default.nix
+++ b/pkgs/development/interpreters/ruby/default.nix
@@ -34,7 +34,7 @@ let
       , libyaml, yamlSupport ? true
       , libffi, fiddleSupport ? true
       , jemalloc, jemallocSupport ? false
-      # By default, ruby has 3 observed references to stdenv.cc:
+      # By default, ruby has 4 observed references to stdenv.cc:
       #
       # - If you run:
       #     ruby -e "puts RbConfig::CONFIG['configure_args']"
@@ -43,6 +43,7 @@ let
       #   Or (usually):
       #     $(nix-build -A ruby)/lib/ruby/2.6.0/x86_64-linux/rbconfig.rb
       # - In $out/lib/libruby.so and/or $out/lib/libruby.dylib
+      # - In mkmf.log files for any of the lib/ruby/gems
       , removeReferencesTo, jitSupport ? false
       , autoreconfHook, bison, autoconf
       , buildEnv, bundler, bundix
@@ -185,6 +186,17 @@ let
                 -t ${stdenv.cc} \
                 $rbConfig
               sed -i '/CC_VERSION_MESSAGE/d' $rbConfig
+              find "$out/lib/ruby/gems" -name mkmf.log \
+                -exec ${removeReferencesTo}/bin/remove-references-to \
+                -t ${stdenv.cc} '{}' +
+            ''
+          }
+          ${
+            lib.optionalString useBaseRuby ''
+              # Get rid of log file references to Ruby.
+              find "$out/lib/ruby/gems" -name mkmf.log \
+                -exec ${removeReferencesTo}/bin/remove-references-to \
+                -t ${baseRuby} '{}' +
             ''
           }
 
