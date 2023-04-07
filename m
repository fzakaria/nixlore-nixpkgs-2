From: "Rynn Blackmon" <Luabee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] More version flag exceptions for cc-wrapper.sh
Date: Fri, 07 Apr 2023 22:06:49 +0000
Message-ID: <225229.patch.c0b6e5063bef@nixpkgs.nixlore.dev>
In-Reply-To: <225229@nixpkgs.nixlore.dev>
References: <225229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225229/commits/c0b6e5063befaffac3f2805d9efc13e3277eb4c3
X-GitHub-Login: Luabee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`--version` or `-dumpversion` should be included in the wrapper's exception rules
---
 pkgs/build-support/cc-wrapper/cc-wrapper.sh | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/build-support/cc-wrapper/cc-wrapper.sh b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
index cf9a351f3950..e98ec9740b2e 100644
--- a/pkgs/build-support/cc-wrapper/cc-wrapper.sh
+++ b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
@@ -188,11 +188,11 @@ if [[ -e @out@/nix-support/add-local-cc-cflags-before.sh ]]; then
     source @out@/nix-support/add-local-cc-cflags-before.sh
 fi
 
-# As a very special hack, if the arguments are just `-v', then don't
-# add anything.  This is to prevent `gcc -v' (which normally prints
-# out the version number and returns exit code 0) from printing out
-# `No input files specified' and returning exit code 1.
-if [ "$*" = -v ]; then
+# As a very special hack, if the arguments are just `-v' (or similar), 
+# then don't add anything.  This is to prevent `gcc -v' (which normally
+# prints out the version number and returns exit code 0) from printing 
+# out `No input files specified' and returning exit code 1.
+if [ "$*" = -v ] || [ "$*" = --version ] || [ "$*" = -dumpversion ]; then
     extraAfter=()
     extraBefore=()
 fi
