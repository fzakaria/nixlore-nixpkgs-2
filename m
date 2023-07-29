From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] npm: add top-level attribute
Date: Sat, 29 Jul 2023 04:02:50 +0000
Message-ID: <245993.patch.85a68d048464@nixpkgs.nixlore.dev>
In-Reply-To: <245993@nixpkgs.nixlore.dev>
References: <245993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245993/commits/85a68d0484640dca90b0396d2bdc4e2a3eea358e
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/node-packages/aliases.nix    |  1 +
 .../node-packages/node-packages.json          |  1 -
 .../node-packages/node-packages.nix           | 18 --------
 pkgs/development/tools/npm/default.nix        | 43 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 5 files changed, 46 insertions(+), 19 deletions(-)
 create mode 100644 pkgs/development/tools/npm/default.nix

diff --git a/pkgs/development/node-packages/aliases.nix b/pkgs/development/node-packages/aliases.nix
index e3ff0d15396a..b111d33d11b5 100644
--- a/pkgs/development/node-packages/aliases.nix
+++ b/pkgs/development/node-packages/aliases.nix
@@ -80,6 +80,7 @@ mapAliases {
   inherit (pkgs) markdownlint-cli2; # added 2023-08-22
   mdctl-cli = self."@medable/mdctl-cli"; # added 2023-08-21
   node-inspector = throw "node-inspector was removed because it was broken"; # added 2023-08-21
+  npm = pkgs.npm; # Added 2023-07-28
   readability-cli = pkgs.readability-cli; # Added 2023-06-12
   reveal-md = pkgs.reveal-md; # added 2023-07-31
   s3http = throw "s3http was removed because it was abandoned upstream"; # added 2023-08-18
diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
index c715380e4f2a..5df018eedf05 100644
--- a/pkgs/development/node-packages/node-packages.json
+++ b/pkgs/development/node-packages/node-packages.json
@@ -203,7 +203,6 @@
 , "node2nix"
 , "nodemon"
 , "np"
-, "npm"
 , "npm-check-updates"
 , "npm-merge-driver"
 , "nrm"
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
index 845812fdad5e..3e4a364a96e7 100644
--- a/pkgs/development/node-packages/node-packages.nix
+++ b/pkgs/development/node-packages/node-packages.nix
@@ -101452,24 +101452,6 @@ in
     bypassCache = true;
     reconstructLock = true;
   };
-  npm = nodeEnv.buildNodePackage {
-    name = "npm";
-    packageName = "npm";
-    version = "9.8.1";
-    src = fetchurl {
-      url = "https://registry.npmjs.org/npm/-/npm-9.8.1.tgz";
-      sha512 = "AfDvThQzsIXhYgk9zhbk5R+lh811lKkLAeQMMhSypf1BM7zUafeIIBzMzespeuVEJ0+LvY36oRQYf7IKLzU3rw==";
-    };
-    buildInputs = globalBuildInputs;
-    meta = {
-      description = "a package manager for JavaScript";
-      homepage = "https://docs.npmjs.com/";
-      license = "Artistic-2.0";
-    };
-    production = true;
-    bypassCache = true;
-    reconstructLock = true;
-  };
   npm-check-updates = nodeEnv.buildNodePackage {
     name = "npm-check-updates";
     packageName = "npm-check-updates";
diff --git a/pkgs/development/tools/npm/default.nix b/pkgs/development/tools/npm/default.nix
new file mode 100644
index 000000000000..981182dde47b
--- /dev/null
+++ b/pkgs/development/tools/npm/default.nix
@@ -0,0 +1,43 @@
+{ lib, stdenvNoCC, fetchurl, nodejs-slim }:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "npm";
+  version = "9.8.1";
+
+  src = fetchurl {
+    url = "https://registry.npmjs.org/npm/-/npm-${finalAttrs.version}.tgz";
+    hash = "sha256-Dz4q6VaSkSdBFLdl2NebZE9j+hYkl9ruVERtmmAOD3k=";
+  };
+
+  dontUnpack = true;
+
+  # We only want to patch shebangs in /bin, and not the whole node_modules
+  dontPatchShebangs = true;
+
+  buildInputs = [ nodejs-slim ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/lib/node_modules/npm/ $out/share/{man/,bash-completion/completions/,fish/vendor_completions.d/}
+    tar xf $src --strip-components=1 -C $out/lib/node_modules/npm/
+    rm $out/lib/node_modules/npm/bin/{npm,npx}
+    patchShebangs --host $out/lib/node_modules/npm/bin/
+    ln -s $out/lib/node_modules/npm/bin/npm-cli.js $out/bin/npm
+    ln -s $out/lib/node_modules/npm/bin/npx-cli.js $out/bin/npx
+    mv $out/lib/node_modules/npm/man/ $out/share/
+    mv $out/lib/node_modules/npm/lib/utils/completion.sh $out/share/bash-completion/completions/npm.bash
+    mv $out/lib/node_modules/npm/lib/utils/completion.fish $out/share/fish/vendor_completions.d/npm.fish
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "A package manager for JavaScript";
+    homepage = "https://docs.npmjs.com/cli";
+    changelog = "https://github.com/npm/cli/releases/tag/v${finalAttrs.version}";
+    license = licenses.artistic2;
+    maintainers = [ maintainers.marsam ];
+    platforms = platforms.all;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index de1abd04295b..836d0c06e347 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11099,6 +11099,8 @@ with pkgs;
 
   notable = callPackage ../applications/misc/notable { };
 
+  npm = callPackage ../development/tools/npm { };
+
   npm-check = callPackage ../development/tools/npm-check { };
 
   nth = with python3Packages; toPythonApplication name-that-hash;
