From: =?utf-8?q?Sebastian_Reu=C3=9Fe?= <seb@schattenkopie.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv/patchShebangs: support env -S
Date: Tue, 15 Nov 2022 07:17:55 +0000
Message-ID: <201292.patch.98715ad78f28@nixpkgs.nixlore.dev>
In-Reply-To: <201292@nixpkgs.nixlore.dev>
References: <201292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201292/commits/98715ad78f2894117280cc4f68c088eff81293c4
X-GitHub-Login: eigengrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GNU env supports passing parameters to the interpreter program via “-S”, which
is a case the patchShebangs hook can readily support.
---
 pkgs/build-support/setup-hooks/patch-shebangs.sh |  5 +++++
 pkgs/test/patch-shebangs/default.nix             | 15 ++++++++++++++-
 2 files changed, 19 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/setup-hooks/patch-shebangs.sh b/pkgs/build-support/setup-hooks/patch-shebangs.sh
index 04ebcd2cc64e..687a8458b6a1 100644
--- a/pkgs/build-support/setup-hooks/patch-shebangs.sh
+++ b/pkgs/build-support/setup-hooks/patch-shebangs.sh
@@ -62,6 +62,11 @@ patchShebangs() {
         fi
 
         if [[ "$oldPath" == *"/bin/env" ]]; then
+            # Support the simple case where env is invoked with only the “-S”
+            # option.
+            if [[ $arg0 == "-S" ]]; then
+                read -r arg0 args <<< "${args}"
+            fi
             # Check for unsupported 'env' functionality:
             # - options: something starting with a '-'
             # - environment variables: foo=bar
diff --git a/pkgs/test/patch-shebangs/default.nix b/pkgs/test/patch-shebangs/default.nix
index 5c49787eee3b..7b877e36b577 100644
--- a/pkgs/test/patch-shebangs/default.nix
+++ b/pkgs/test/patch-shebangs/default.nix
@@ -29,9 +29,22 @@ let
         assertion = "grep \"^#!$NIX_STORE/path/to/sh\" $out/bin/test > /dev/null";
       };
     };
+
+    handles-env-S = stdenv.mkDerivation {
+      name = "handles-env-S";
+      dontUnpack = true;
+      installPhase = ''
+        mkdir -p $out/bin
+        echo "#!/usr/bin/env -S bash -e -ux" > $out/bin/test
+        chmod +x $out/bin/test
+      '';
+      passthru = {
+        assertion = "grep -E \"^#!$NIX_STORE/[^/]+/bin/bash -e -ux\" $out/bin/test > /dev/null";
+      };
+    };
   };
 in runCommand "patch-shebangs-test" {
-  passthru = { inherit (tests) bad-shebang ignores-nix-store; };
+  passthru = { inherit (tests) bad-shebang ignores-nix-store handles-env-S; };
   meta.platforms = lib.platforms.all;
 } ''
   validate() {
