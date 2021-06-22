From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] vscode-extensions: refactor sources manifest
Date: Tue, 22 Jun 2021 02:58:47 +0000
Message-ID: <127741.patch.8520e020a256@nixpkgs.nixlore.dev>
In-Reply-To: <127741@nixpkgs.nixlore.dev>
References: <127741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127741/commits/8520e020a256401f85a0b276309975f15a294ef7
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- By moving the marketplae references to a file
  we can auto-update them easily with a script
---
 pkgs/misc/vscode-extensions/default.nix       | 100 +++---------------
 pkgs/misc/vscode-extensions/sources.nix       |  86 +++++++++++++++
 .../update_installed_exts.sh                  |  26 ++++-
 3 files changed, 126 insertions(+), 86 deletions(-)
 create mode 100644 pkgs/misc/vscode-extensions/sources.nix

diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
index 36b300b53b75..117395599a18 100644
--- a/pkgs/misc/vscode-extensions/default.nix
+++ b/pkgs/misc/vscode-extensions/default.nix
@@ -3,6 +3,8 @@
 let
   inherit (vscode-utils) buildVscodeMarketplaceExtension;
 
+  sources = import ./sources.nix;
+
   #
   # Unless there is a good reason not to, we attempt to use the same name as the
   # extension's unique identifier (the name the extension gets when installed
@@ -13,12 +15,7 @@ let
   baseExtensions = self: lib.mapAttrs (_n: lib.recurseIntoAttrs)
     {
       _4ops.terraform = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          publisher = "4ops";
-          name = "terraform";
-          version = "0.2.1";
-          sha256 = "196026a89pizj8p0hqdgkyllj2spx2qwpynsaqjq17s8v15vk5dg";
-        };
+        mktplcRef = sources."4ops.terraform";
         meta = {
           license = lib.licenses.mit;
           maintainers = with lib.maintainers; [ kamadorueda ];
@@ -98,12 +95,7 @@ let
       };
 
       ms-python.vscode-pylance = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "vscode-pylance";
-          publisher = "MS-python";
-          version = "2020.11.2";
-          sha256 = "0n2dm21vgzir3hx1m3pmx7jq4zy3hdxfsandd2wv5da4fs9b5g50";
-        };
+        mktplcRef = sources."ms-python.vscode-pylance";
 
         buildInputs = [ nodePackages.pyright ];
 
@@ -144,12 +136,7 @@ let
       };
 
       bbenoist.Nix = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "Nix";
-          publisher = "bbenoist";
-          version = "1.0.1";
-          sha256 = "0zd0n9f5z1f0ckzfjr38xw2zzmcxg1gjrava7yahg5cvdcw6l35b";
-        };
+        mktplcRef = sources."bbenoist.Nix";
         meta = with lib; {
           license = licenses.mit;
         };
@@ -233,24 +220,14 @@ let
       };
 
       coenraads.bracket-pair-colorizer-2 = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "bracket-pair-colorizer-2";
-          publisher = "CoenraadS";
-          version = "0.2.0";
-          sha256 = "0nppgfbmw0d089rka9cqs3sbd5260dhhiipmjfga3nar9vp87slh";
-        };
+        mktplcRef = sources."CoenraadS.bracket-pair-colorizer-2";
         meta = with lib; {
           license = licenses.mit;
         };
       };
 
       coolbear.systemd-unit-file = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          publisher = "coolbear";
-          name = "systemd-unit-file";
-          version = "1.0.6";
-          sha256 = "0sc0zsdnxi4wfdlmaqwb6k2qc21dgwx6ipvri36x7agk7m8m4736";
-        };
+        mktplcRef = sources."coolbear.systemd-unit-file";
         meta = {
           license = lib.licenses.mit;
           maintainers = with lib.maintainers; [ kamadorueda ];
@@ -349,12 +326,7 @@ let
       };
 
       eamodio.gitlens = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "gitlens";
-          publisher = "eamodio";
-          version = "11.5.1";
-          sha256 = "sha256-Ic7eT8WX2GDYIj/aTu1d4m+fgPtXe4YQx04G0awbwnM=";
-        };
+        mktplcRef = sources."eamodio.gitlens";
         meta = with lib; {
           changelog = "https://marketplace.visualstudio.com/items/eamodio.gitlens/changelog";
           description = "GitLens supercharges the Git capabilities built into Visual Studio Code.";
@@ -548,12 +520,7 @@ let
       };
 
       jkillian.custom-local-formatters = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          publisher = "jkillian";
-          name = "custom-local-formatters";
-          version = "0.0.4";
-          sha256 = "1pmqnc759fq86g2z3scx5xqpni9khcqi5z2kpl1kb7yygsv314gm";
-        };
+        mktplcRef = sources."jkillian.custom-local-formatters";
         meta = {
           license = lib.licenses.mit;
           maintainers = with lib.maintainers; [ kamadorueda ];
@@ -626,12 +593,7 @@ let
       };
 
       haskell.haskell = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "haskell";
-          publisher = "haskell";
-          version = "1.1.0";
-          sha256 = "1wg06lyk0qn9jd6gi007sg7v0z9z8gwq7x2449d4ihs9n3w5l0gb";
-        };
+        mktplcRef = sources."haskell.haskell";
         meta = with lib; {
           license = licenses.mit;
         };
@@ -775,12 +737,7 @@ let
       };
 
       justusadam.language-haskell = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "language-haskell";
-          publisher = "justusadam";
-          version = "3.2.1";
-          sha256 = "0lxp8xz17ciy93nj4lzxqvz71vw1zdyamrnh2n792yair8890rr6";
-        };
+        mktplcRef = sources."justusadam.language-haskell";
         meta = {
           license = lib.licenses.bsd3;
         };
@@ -799,12 +756,7 @@ let
       };
 
       mads-hartmann.bash-ide-vscode = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          publisher = "mads-hartmann";
-          name = "bash-ide-vscode";
-          version = "1.11.0";
-          sha256 = "1hq41fy2v1grjrw77mbs9k6ps6gncwlydm03ipawjnsinxc9rdkp";
-        };
+        mktplcRef = sources."mads-hartmann.bash-ide-vscode";
         meta = {
           license = lib.licenses.mit;
           maintainers = with lib.maintainers; [ kamadorueda ];
@@ -913,12 +865,7 @@ let
       };
 
       ms-toolsai.jupyter = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "jupyter";
-          publisher = "ms-toolsai";
-          version = "2021.5.745244803";
-          sha256 = "0gjpsp61l8daqa87mpmxcrvsvb0pc2vwg7xbkvwn0f13c1739w9p";
-        };
+        mktplcRef = sources."ms-toolsai.jupyter";
         meta = {
           license = lib.licenses.unfree;
         };
@@ -1078,12 +1025,7 @@ let
       };
 
       shardulm94.trailing-spaces = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          publisher = "shardulm94";
-          name = "trailing-spaces";
-          version = "0.3.1";
-          sha256 = "0h30zmg5rq7cv7kjdr5yzqkkc1bs20d72yz9rjqag32gwf46s8b8";
-        };
+        mktplcRef = sources."shardulm94.trailing-spaces";
         meta = {
           license = lib.licenses.mit;
           maintainers = with lib.maintainers; [ kamadorueda ];
@@ -1156,12 +1098,7 @@ let
       };
 
       streetsidesoftware.code-spell-checker = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "code-spell-checker";
-          publisher = "streetsidesoftware";
-          version = "1.10.2";
-          sha256 = "1ll046rf5dyc7294nbxqk5ya56g2bzqnmxyciqpz2w5x7j75rjib";
-        };
+        mktplcRef = sources."streetsidesoftware.code-spell-checker";
         meta = with lib; {
           license = licenses.mit;
         };
@@ -1197,12 +1134,7 @@ let
       };
 
       tamasfe.even-better-toml = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "even-better-toml";
-          publisher = "tamasfe";
-          version = "0.9.3";
-          sha256 = "16x2y58hkankazpwm93j8lqdn3mala7iayck548kki9zx4qrhhck";
-        };
+        mktplcRef = sources."tamasfe.even-better-toml";
         meta = {
           license = lib.licenses.mit;
         };
diff --git a/pkgs/misc/vscode-extensions/sources.nix b/pkgs/misc/vscode-extensions/sources.nix
new file mode 100644
index 000000000000..ca470a33a5f7
--- /dev/null
+++ b/pkgs/misc/vscode-extensions/sources.nix
@@ -0,0 +1,86 @@
+{
+  "4ops.terraform" = {
+    name = "terraform";
+    publisher = "4ops";
+    sha256 = "196026a89pizj8p0hqdgkyllj2spx2qwpynsaqjq17s8v15vk5dg";
+    version = "0.2.1";
+  };
+  "CoenraadS.bracket-pair-colorizer-2" = {
+    name = "bracket-pair-colorizer-2";
+    publisher = "CoenraadS";
+    sha256 = "0nppgfbmw0d089rka9cqs3sbd5260dhhiipmjfga3nar9vp87slh";
+    version = "0.2.0";
+  };
+  "bbenoist.Nix" = {
+    name = "Nix";
+    publisher = "bbenoist";
+    sha256 = "0zd0n9f5z1f0ckzfjr38xw2zzmcxg1gjrava7yahg5cvdcw6l35b";
+    version = "1.0.1";
+  };
+  "coolbear.systemd-unit-file" = {
+    name = "systemd-unit-file";
+    publisher = "coolbear";
+    sha256 = "0sc0zsdnxi4wfdlmaqwb6k2qc21dgwx6ipvri36x7agk7m8m4736";
+    version = "1.0.6";
+  };
+  "eamodio.gitlens" = {
+    name = "gitlens";
+    publisher = "eamodio";
+    sha256 = "sha256-Ic7eT8WX2GDYIj/aTu1d4m+fgPtXe4YQx04G0awbwnM=";
+    version = "11.5.1";
+  };
+  "haskell.haskell" = {
+    name = "haskell";
+    publisher = "haskell";
+    sha256 = "1wg06lyk0qn9jd6gi007sg7v0z9z8gwq7x2449d4ihs9n3w5l0gb";
+    version = "1.1.0";
+  };
+  "jkillian.custom-local-formatters" = {
+    name = "custom-local-formatters";
+    publisher = "jkillian";
+    sha256 = "1pmqnc759fq86g2z3scx5xqpni9khcqi5z2kpl1kb7yygsv314gm";
+    version = "0.0.4";
+  };
+  "justusadam.language-haskell" = {
+    name = "language-haskell";
+    publisher = "justusadam";
+    sha256 = "0lxp8xz17ciy93nj4lzxqvz71vw1zdyamrnh2n792yair8890rr6";
+    version = "3.2.1";
+  };
+  "mads-hartmann.bash-ide-vscode" = {
+    name = "bash-ide-vscode";
+    publisher = "mads-hartmann";
+    sha256 = "1hq41fy2v1grjrw77mbs9k6ps6gncwlydm03ipawjnsinxc9rdkp";
+    version = "1.11.0";
+  };
+  "ms-python.vscode-pylance" = {
+    name = "vscode-pylance";
+    publisher = "MS-python";
+    sha256 = "0n2dm21vgzir3hx1m3pmx7jq4zy3hdxfsandd2wv5da4fs9b5g50";
+    version = "2020.11.2";
+  };
+  "ms-toolsai.jupyter" = {
+    name = "jupyter";
+    publisher = "ms-toolsai";
+    sha256 = "0gjpsp61l8daqa87mpmxcrvsvb0pc2vwg7xbkvwn0f13c1739w9p";
+    version = "2021.5.745244803";
+  };
+  "shardulm94.trailing-spaces" = {
+    name = "trailing-spaces";
+    publisher = "shardulm94";
+    sha256 = "0h30zmg5rq7cv7kjdr5yzqkkc1bs20d72yz9rjqag32gwf46s8b8";
+    version = "0.3.1";
+  };
+  "streetsidesoftware.code-spell-checker" = {
+    name = "code-spell-checker";
+    publisher = "streetsidesoftware";
+    sha256 = "1ll046rf5dyc7294nbxqk5ya56g2bzqnmxyciqpz2w5x7j75rjib";
+    version = "1.10.2";
+  };
+  "tamasfe.even-better-toml" = {
+    name = "even-better-toml";
+    publisher = "tamasfe";
+    sha256 = "16x2y58hkankazpwm93j8lqdn3mala7iayck548kki9zx4qrhhck";
+    version = "0.9.3";
+  };
+}
diff --git a/pkgs/misc/vscode-extensions/update_installed_exts.sh b/pkgs/misc/vscode-extensions/update_installed_exts.sh
index 659ed8da791e..949b97e9a6a4 100755
--- a/pkgs/misc/vscode-extensions/update_installed_exts.sh
+++ b/pkgs/misc/vscode-extensions/update_installed_exts.sh
@@ -1,5 +1,5 @@
 #! /usr/bin/env nix-shell
-#! nix-shell -i bash -p curl jq unzip
+#! nix-shell -i bash -p curl jq nixpkgs-fmt unzip
 set -eu -o pipefail
 
 # Helper to just fail with a message and non-zero exit code.
@@ -68,7 +68,29 @@ do
     OWNER=$(echo "$i" | cut -d. -f1)
     EXT=$(echo "$i" | cut -d. -f2)
 
-    get_vsixpkg "$OWNER" "$EXT"
+    ref=$(get_vsixpkg "$OWNER" "$EXT")
+    echo "$ref"
+    if test -v UPDATE_SOURCES; then
+        if ! from=$(nix-instantiate --eval --expr "(import ./sources.nix).\"$i\".version") 2>&1 1>/dev/null; then
+            # The extension must exist in the manifest in order to update it
+            continue
+        fi
+
+        # Update the manifest
+        nix-instantiate --eval --expr --strict \
+            "(import ./sources.nix) // {\"$i\" = $ref;}" \
+            | sed 's|;|;\n|g' \
+            | nixpkgs-fmt \
+            > sources2.nix
+        mv sources2.nix sources.nix
+        to=$(nix-instantiate --eval --expr "(import ./sources.nix).\"$i\".version")
+
+        # Auto-commit its changes
+        if test "$from" != "$to"; then
+            git add ./sources.nix
+            git commit -m "vscode-extensions.$i: ${from//\"/} -> ${to//\"/}"
+        fi
+    fi
 done
 # Close off the nix expression.
 printf '];\n}'
