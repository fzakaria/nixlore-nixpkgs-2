From: "Silvan Mosberger" <contact@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pkgs.formats.toml: Use execline
Date: Sun, 13 Aug 2023 17:00:18 +0000
Message-ID: <248945.patch.11e0f3ba2430@nixpkgs.nixlore.dev>
In-Reply-To: <248945@nixpkgs.nixlore.dev>
References: <248945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248945/commits/11e0f3ba2430b0e3168bbb3e00f7fda861a7f5e0
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Avoids bash completely, making the build about 70% faster

Measured with `measure.sh "$(nix-instantiate test.nix)"`, where `measure.sh` contains:

    #!/usr/bin/env nix-shell
    #!nix-shell -i bash -p ripgrep moreutils sta
    set -euo pipefail

    drv=$1
    tmp=$(mktemp -d)
    trap 'rm -rf "$tmp"' EXIT

    nix-store -r "$drv" >/dev/null

    for f in $(seq 10); do
        nix-store -r "$drv" --check -vvv 2>&1 | \
            rg --line-buffered \
                -e "building of '$drv!\*' from .drv file: created" \
                -e "building of '$drv!\*' from .drv file: done" \
            | ts '%.S' -i \
            | tail -1 \
            | cut -d' ' -f1 \
            >> "$tmp/times"
    done

    sta --transpose -n --mean --sd <"$tmp/times"

And `test.nix` contains:

    with import ./. {};
    (pkgs.formats.toml {}).generate "test.toml" { }
---
 pkgs/pkgs-lib/formats.nix | 22 +++++++++++++++-------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
index 41fb09350d4d..a5947af3a8e0 100644
--- a/pkgs/pkgs-lib/formats.nix
+++ b/pkgs/pkgs-lib/formats.nix
@@ -210,13 +210,21 @@ rec {
       };
     in valueType;
 
-    generate = name: value: pkgs.callPackage ({ runCommand, json2toml }: runCommand name {
-      nativeBuildInputs = [ json2toml ];
-      value = builtins.toJSON value;
-      passAsFile = [ "value" ];
-    } ''
-      json2toml "$valuePath" --print-output > "$out"
-    '') {};
+    generate = name: value: pkgs.callPackage ({ stdenv, buildPackages }:
+      derivation {
+        inherit name;
+        system = stdenv.system;
+        builder = "${lib.getBin buildPackages.execline}/bin/exec";
+        args = [
+          # Redirect stdout to $out
+          "${lib.getBin buildPackages.execline}/bin/redirfd" "-w" "1" (placeholder "out")
+          # Substitute ${valuePath} with the $valuePath environment variable
+          "${lib.getBin buildPackages.execline}/bin/importas" "valuePath" "valuePath"
+          "${lib.getBin buildPackages.json2toml}/bin/json2toml" "\${valuePath}" "--print-output"
+        ];
+        value = builtins.toJSON value;
+        passAsFile = [ "value" ];
+      }) {};
 
   };
 
