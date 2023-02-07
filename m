From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] make-derivation.nix: Support structuredAttrs in inputDerivation
Date: Tue, 07 Feb 2023 18:18:06 +0000
Message-ID: <215173.patch.b44502b6380b@nixpkgs.nixlore.dev>
In-Reply-To: <215173@nixpkgs.nixlore.dev>
References: <215173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215173/commits/b44502b6380b6b110f9b6abd20da29fde69d5ddf
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/make-derivation.nix | 33 ++++++++++++++++++++-----
 1 file changed, 27 insertions(+), 6 deletions(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 3d60934557c6..ac4c7a767111 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -563,12 +563,33 @@ lib.extendDerivation
        _derivation_original_args = derivationArg.args;
 
        builder = stdenv.shell;
-       # The bash builtin `export` dumps all current environment variables,
-       # which is where all build input references end up (e.g. $PATH for
-       # binaries). By writing this to $out, Nix can find and register
-       # them as runtime dependencies (since Nix greps for store paths
-       # through $out to find them)
-       args = [ "-c" "export > $out" ];
+       args =
+          if __structuredAttrs
+          then
+            [ "-c"
+              ''
+                set -ex
+                function dog {
+                  while read ln; do echo \"$ln\"; done
+                }
+                (
+                  echo 'NOTE: this file only serves as a garbage collection root. inputDerivation'
+                  echo '      should produce a directory instead of a file, but currently it can'
+                  echo '      not, as it can not reference mkdir.'
+                  echo '.attrs.json:'
+                  dog < .attrs.json
+                  echo '.attrs.sh:'
+                  dog < .attrs.sh
+                ) >''${outputs[out]}
+              ''
+            ]
+          else
+            # The bash builtin `export` dumps all current environment variables,
+            # which is where all build input references end up (e.g. $PATH for
+            # binaries). By writing this to $out, Nix can find and register
+            # them as runtime dependencies (since Nix greps for store paths
+            # through $out to find them)
+            [ "-c" "export > $out" ];
 
        # inputDerivation produces the inputs; not the outputs, so any
        # restrictions on what used to be the outputs don't serve a purpose
