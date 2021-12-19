From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-version: print the booted generation
Date: Sun, 19 Dec 2021 17:02:18 +0000
Message-ID: <151343.patch.793eee54e602@nixpkgs.nixlore.dev>
In-Reply-To: <151343@nixpkgs.nixlore.dev>
References: <151343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151343/commits/793eee54e602a4cd3728410e74a5767654a1494c
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The booted generation has impact on things like ZFS, kernel versions,
modules, etc. It is useful to notice if the booted generation is very
old.
---
 nixos/modules/installer/tools/nixos-version.sh | 5 ++++-
 nixos/tests/misc.nix                           | 2 +-
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/installer/tools/nixos-version.sh b/nixos/modules/installer/tools/nixos-version.sh
index 59a9c572b418..adfdcd1bb74b 100644
--- a/nixos/modules/installer/tools/nixos-version.sh
+++ b/nixos/modules/installer/tools/nixos-version.sh
@@ -19,6 +19,9 @@ case "$1" in
 EOF
     ;;
   *)
-    echo "@version@ (@codeName@)"
+    if [ -e /run/booted-system/nixos-version ]; then
+        printf "Booted generation: %s\n" "$(cat /run/booted-system/nixos-version)"
+    fi
+    echo "Current generation: @version@ (@codeName@)"
     ;;
 esac
diff --git a/nixos/tests/misc.nix b/nixos/tests/misc.nix
index 0587912c9a22..b5bb08eba2d3 100644
--- a/nixos/tests/misc.nix
+++ b/nixos/tests/misc.nix
@@ -69,7 +69,7 @@ import ./make-test-python.nix ({ pkgs, ...} : rec {
               raise Exception("narSize not set")
 
       with subtest("nixos-version"):
-          machine.succeed("[ `nixos-version | wc -w` = 2 ]")
+          machine.succeed("[ `nixos-version | wc -w` = 7 ]")
 
       with subtest("nixos-rebuild"):
           assert "NixOS module" in machine.succeed("nixos-rebuild --help")
