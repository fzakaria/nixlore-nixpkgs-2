From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-option: init at 1.0
Date: Sun, 31 Oct 2021 14:26:46 +0000
Message-ID: <143999.patch.576b42290034@nixpkgs.nixlore.dev>
In-Reply-To: <143999@nixpkgs.nixlore.dev>
References: <143999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143999/commits/576b422900340eeb3d461cecb205bc4dc7dedc67
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit adds a wrapper around `nixos-option` that brings it to
work in the flake era making it possible to use for other module systems
like home-manager and custom ones. The selected attr must expose the
options and config from evalModules.
---
 pkgs/tools/nix/nix-option/default.nix | 34 +++++++++++
 pkgs/tools/nix/nix-option/options     | 81 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 +
 3 files changed, 117 insertions(+)
 create mode 100644 pkgs/tools/nix/nix-option/default.nix
 create mode 100755 pkgs/tools/nix/nix-option/options

diff --git a/pkgs/tools/nix/nix-option/default.nix b/pkgs/tools/nix/nix-option/default.nix
new file mode 100644
index 000000000000..59b38e35e675
--- /dev/null
+++ b/pkgs/tools/nix/nix-option/default.nix
@@ -0,0 +1,34 @@
+{
+  stdenv
+, lib
+, callPackage
+, makeWrapper
+, nixos-option
+, ncurses
+, ...
+}:
+let
+  inherit (lib) makeBinPath;
+in
+stdenv.mkDerivation {
+  pname = "nix-option";
+  version = "1.0";
+
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  installPhase = ''
+    # mkdir -p $out/bin
+    makeWrapper "${./options}" "$out/bin/nix-option" \
+      --prefix PATH : "${makeBinPath [ nixos-option ncurses ]}"
+  '';
+  dontUnpack = true;
+
+  meta = with lib; {
+    description = "nixos-option, but for the flake era";
+    license = licenses.mit;
+    maintainers = with maintainers; [ lucasew ];
+    platforms = nixos-option.meta.platforms;
+  };
+}
diff --git a/pkgs/tools/nix/nix-option/options b/pkgs/tools/nix/nix-option/options
new file mode 100755
index 000000000000..20218929f0e0
--- /dev/null
+++ b/pkgs/tools/nix/nix-option/options
@@ -0,0 +1,81 @@
+#!/usr/bin/env bash
+
+TEMPFILE=`mktemp`.nix
+
+echo '
+let
+    flake-compat = builtins.fetchTarball {
+        url = "https://github.com/edolstra/flake-compat/archive/master.tar.gz";
+    };
+in
+' > $TEMPFILE
+
+function usage {
+    echo "
+$(tput bold)nix-option$(tput sgr0) [my flags] [option] [nixos-option flags]
+
+$(tput bold)my flags$(tput sgr0)
+    --flake: which flake with configuration to inspect
+        If this flag is omitted then nixos-option will have the default behavior
+        Example: .#nixosConfigurations.main
+    -h, --help: show this help message
+    --no-delete-tmpfile, -n: do not delete the generated nix file
+
+$(tput bold)option$(tput sgr0)
+    the option to be inspected in the same format as is in nixos-option
+
+$(tput bold)nixos-option flags$(tput sgr0)
+    Same as nixos-option (8)
+    "
+}
+
+if [ $# == 0 ]; then
+    usage
+    exit 0
+fi
+
+function cleanup {
+    if [ $DELETE_TMPFILE == 1 ]; then
+        rm "$TEMPFILE"
+    fi
+}
+trap cleanup EXIT
+
+DELETE_TMPFILE=1
+FLAKED=0
+
+while true; do
+    case "$1" in
+        --help | -h)
+            usage
+            exit 0
+        ;;
+        --no-delete-tmpfile | -n)
+            shift
+            DELETE_TMPFILE=0
+        ;;
+        --flake)
+            shift
+            IFS='#' read -a FLAKE_PARTS <<< "$1"
+            shift
+            echo "$FLAKE_PARTS"
+            if [[ "${FLAKE_PARTS[0]}" =~ ^[./] ]]; then
+                DIR=`cd "${FLAKE_PARTS[0]}"; pwd`
+                echo "(import flake-compat {src = \"$DIR\";}).defaultNix.${FLAKE_PARTS[1]}" >> $TEMPFILE
+            else
+                echo "(import flake-compat {src = \"${FLAKE_PARTS[0]}\";}).defaultNix.${FLAKE_PARTS[1]}" >> $TEMPFILE
+            fi
+            FLAKED=1
+        ;;
+        *)
+            break
+        ;;
+    esac
+done
+
+if [ $FLAKED == 1 ]; then
+    nixos-option --config_expr "(import $TEMPFILE).config" --options_expr "(import "$TEMPFILE").options" "$@"
+else
+    nixos-option "$@"
+fi
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2e692f29295c..0e7fcfc3259a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32359,6 +32359,8 @@ with pkgs;
     (import ../../nixos/lib/make-options-doc/default.nix)
     ({ inherit pkgs lib; } // attrs);
 
+  nix-option = callPackage ../tools/nix/nix-option {};
+
   nixos-install-tools = callPackage ../tools/nix/nixos-install-tools { };
 
   nixui = callPackage ../tools/package-management/nixui { node_webkit = nwjs_0_12; };
