From: "Silvan Mosberger" <contact@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pkgs.formats.toml: Switch to json2toml
Date: Sun, 13 Aug 2023 17:00:17 +0000
Message-ID: <248945.patch.bbe454dca31e@nixpkgs.nixlore.dev>
In-Reply-To: <248945@nixpkgs.nixlore.dev>
References: <248945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248945/commits/bbe454dca31ed1368e9fc5a79f72ad41d9f0dc46
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Avoids the Python runtime, making the build about 65% faster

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
 pkgs/pkgs-lib/formats.nix       | 6 +++---
 pkgs/pkgs-lib/tests/formats.nix | 2 +-
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
index 3a47d3dc849c..41fb09350d4d 100644
--- a/pkgs/pkgs-lib/formats.nix
+++ b/pkgs/pkgs-lib/formats.nix
@@ -210,12 +210,12 @@ rec {
       };
     in valueType;
 
-    generate = name: value: pkgs.callPackage ({ runCommand, remarshal }: runCommand name {
-      nativeBuildInputs = [ remarshal ];
+    generate = name: value: pkgs.callPackage ({ runCommand, json2toml }: runCommand name {
+      nativeBuildInputs = [ json2toml ];
       value = builtins.toJSON value;
       passAsFile = [ "value" ];
     } ''
-      json2toml "$valuePath" "$out"
+      json2toml "$valuePath" --print-output > "$out"
     '') {};
 
   };
diff --git a/pkgs/pkgs-lib/tests/formats.nix b/pkgs/pkgs-lib/tests/formats.nix
index 80df247f7b6a..4f4f74a65723 100644
--- a/pkgs/pkgs-lib/tests/formats.nix
+++ b/pkgs/pkgs-lib/tests/formats.nix
@@ -213,9 +213,9 @@ in runBuildTests {
 
       [attrs]
       foo = "foo"
-
       [level1.level2.level3]
       level4 = "deep"
+
     '';
   };
 
