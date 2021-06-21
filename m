From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] makeWrapper: Add support for deduplicated vars
Date: Mon, 21 Jun 2021 14:08:05 +0000
Message-ID: <127678.patch.494d2ddf1472@nixpkgs.nixlore.dev>
In-Reply-To: <127678@nixpkgs.nixlore.dev>
References: <127678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127678/commits/494d2ddf1472471a1715fdf34dcdc38ed14e0408
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This implements the same behaviour as --prefix and --suffix but it will
not add the same value a second time.

Example usage:

$ makeWrapper $PWD/wrapped $PWD/wrapper --prefix-dedup VAR : abc

$ ./wrapper
Value is abc

$ VAR=aaaa ./wrapper
Value is abc:aaaa

$ VAR=abc ./wrapper
Value is abc

$ VAR=foo:abc ./wrapper
Value is abc:foo

The last example shows how the prefixed value is always put at the
beginning, even when the variable from the outside environment puts it
at the end.
---
 nixos/tests/makeWrapper.nix                   | 18 +++++++++++++++
 .../build-support/setup-hooks/make-wrapper.sh | 23 +++++++++++++++++--
 2 files changed, 39 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/makeWrapper.nix b/nixos/tests/makeWrapper.nix
index 211d69b6762f..49ee71961b21 100644
--- a/nixos/tests/makeWrapper.nix
+++ b/nixos/tests/makeWrapper.nix
@@ -41,6 +41,8 @@ import ./make-test-python.nix ({ ... }: {
       (mkWrapperBinary { name = "test-suffix"; args = [ "--suffix" "VAR" ":" "abc" ]; })
       (mkWrapperBinary { name = "test-suffix-spaces"; args = [ "--suffix" "VAR" " : " "abc" ]; })
       (mkWrapperBinary { name = "test-prefix-and-suffix"; args = [ "--prefix" "VAR" ":" "foo" "--suffix" "VAR" ":" "bar" ]; })
+      (mkWrapperBinary { name = "test-prefix-dedup"; args = [ "--prefix-dedup" "VAR" ":" "abc" ]; })
+      (mkWrapperBinary { name = "test-prefix-dedup-multi"; args = [ "--prefix-dedup" "VAR" ":" "abc:abc" ]; })
       (mkWrapperBinary { name = "test-suffix-each"; args = [ "--suffix-each" "VAR" ":" "foo bar" ]; })
       (mkWrapperBinary { name = "test-suffix-contents"; args = [ "--suffix-contents" "VAR" ":" "${foofile} ${barfile}" ]; })
       (mkWrapperBinary { name = "test-prefix-contents"; args = [ "--prefix-contents" "VAR" ":" "${foofile} ${barfile}" ]; })
@@ -105,6 +107,22 @@ import ./make-test-python.nix ({ ... }: {
         # --prefix in combination with --suffix
         equals('VAR=abc test-prefix-and-suffix', 'var=foo:abc:bar')
 
+    with subtest('prefix-dedup'):
+        # --prefix-dedup works
+        equals('test-prefix-dedup', 'abc')
+        # Prepends value as expected
+        equals('VAR=foo test-prefix-dedup', 'abc:foo')
+        # Prepends value only once
+        equals('VAR=abc test-prefix-dedup', 'abc')
+        equals('VAR=abc:foo test-prefix-dedup', 'abc:foo')
+        # Moves value to the front if it already existed
+        equals('VAR=foo:abc test-prefix-dedup', 'abc:foo')
+        # Doesn't overwrite parts of the string
+        equals('VAR=test:abcde:test test-prefix-dedup', 'abc:test:abcde:test')
+        # Only append the value once when given multiple times in a parameter
+        # to makeWrapper
+        equals('test-prefix-dedup', 'abc')
+
     with subtest('suffix-each/prefix-contents/suffix-contents'):
         # --suffix-each works
         equals('VAR=abc test-suffix-each', 'var=abc:foo:bar')
diff --git a/pkgs/build-support/setup-hooks/make-wrapper.sh b/pkgs/build-support/setup-hooks/make-wrapper.sh
index 8b7012677cd5..9701b90b8770 100644
--- a/pkgs/build-support/setup-hooks/make-wrapper.sh
+++ b/pkgs/build-support/setup-hooks/make-wrapper.sh
@@ -23,6 +23,8 @@ assertExecutable() {
 
 # --prefix          ENV SEP VAL   : suffix/prefix ENV with VAL, separated by SEP
 # --suffix
+# --prefix-dedup    ENV SEP VAL   : same as --prefix/--suffix, but adding the same value twice skips it
+# --suffix-dedup
 # --suffix-each     ENV SEP VALS  : like --suffix, but VALS is a list
 # --prefix-contents ENV SEP FILES : like --suffix-each, but contents of FILES
 #                                   are read first and used as VALS
@@ -61,13 +63,30 @@ makeWrapper() {
             command="${params[$((n + 1))]}"
             n=$((n + 1))
             echo "$command" >> "$wrapper"
-        elif [[ ("$p" == "--suffix") || ("$p" == "--prefix") ]]; then
+        elif [[ ("$p" == "--suffix") || ("$p" == "--prefix") || ("$p" == "--suffix-dedup") || ("$p" == "--prefix-dedup") ]]; then
             varName="${params[$((n + 1))]}"
             separator="${params[$((n + 2))]}"
             value="${params[$((n + 3))]}"
             n=$((n + 3))
             if test -n "$value"; then
-                if test "$p" = "--suffix"; then
+                if [[ "$p" == *'-dedup' ]]; then
+                    {
+                        # We need extended globbing for ?()
+                        echo "shopt -s extglob"
+                        # This abomination removes all occurences of the value that is to be prepended/appended.
+                        # We add (or re-add) the value later. This ensures it's always the last or first value.
+                        # As an example, adding /bin to a colon-separated environment variable would remove:
+                        # - /bin:*
+                        # - *:/bin:*
+                        # - *:/bin
+                        echo "export $varName=\"\${$varName//?(${separator})$value?(${separator})/}\""
+                        # Disable the extended glob afterwards - slower when this code
+                        # is run multiple times but prevents potential breakages of other code
+                        echo "shopt -u extglob"
+                    } >> "$wrapper"
+                fi
+
+                if [[ "$p" == '--suffix'* ]]; then
                     echo "export $varName=\$$varName\${$varName:+${separator@Q}}${value@Q}" >> "$wrapper"
                 else
                     echo "export $varName=${value@Q}\${$varName:+${separator@Q}}\$$varName" >> "$wrapper"
