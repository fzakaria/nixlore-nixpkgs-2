From: "Jichao Ouyang" <oyanglulu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] buildBunModules: init
Date: Sun, 19 Mar 2023 08:41:21 +0000
Message-ID: <221981.patch.d838290d323d@nixpkgs.nixlore.dev>
In-Reply-To: <221981@nixpkgs.nixlore.dev>
References: <221981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221981/commits/d838290d323da3bb6ce9e945a96b1daabfec8766
X-GitHub-Login: jcouyang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/bun/default.nix | 59 ++++++++++++++++++++++++++++++
 pkgs/build-support/bun/readme.md   | 23 ++++++++++++
 pkgs/test/bun                      |  1 +
 pkgs/test/default.nix              |  2 +
 pkgs/top-level/all-packages.nix    |  2 +
 5 files changed, 87 insertions(+)
 create mode 100644 pkgs/build-support/bun/default.nix
 create mode 100644 pkgs/build-support/bun/readme.md
 create mode 160000 pkgs/test/bun

diff --git a/pkgs/build-support/bun/default.nix b/pkgs/build-support/bun/default.nix
new file mode 100644
index 000000000000..b8cad5a193d3
--- /dev/null
+++ b/pkgs/build-support/bun/default.nix
@@ -0,0 +1,59 @@
+{ bun, lib, stdenv, makeWrapper, runCommand, nix-update }:
+
+{ vendorSha256 ? "", name ? "${args'.pname}-${args'.version}", buildInputs ? [ ]
+, nativeBuildInputs ? [ ], prod ? true, bunlock ? (args'.src + "/bun.lockb")
+, src, ... }@args':
+
+with builtins;
+
+let
+  cleanSourceFilter = name: type:
+    let baseName = baseNameOf (toString name);
+    in lib.cleanSourceFilter name type
+    && !(baseName == "node_modules" || baseName == "node_modules.bun");
+  args = removeAttrs args' [ "overrideModAttrs" "vendorSha256" "prod" "src" ];
+  node_modules = stdenv.mkDerivation ({
+    name = "${name}-node_modules";
+    impureEnvVars = lib.fetchers.proxyImpureEnvVars
+      ++ [ "GIT_PROXY_COMMAND" "SOCKS_SERVER" ];
+    srcs = [ (args'.src + "/package.json") bunlock ];
+    nativeBuildInputs = nativeBuildInputs ++ [ bun ];
+    unpackPhase = ''
+      for _src in $srcs; do
+        file=$(stripHash "$_src")
+        cp "$_src" $file
+        chmod 644 $file
+      done
+    '';
+    dontConfigure = true;
+    buildPhase = ''
+      bun install --no-progress ${if prod then "--production" else ""}
+    '';
+    installPhase = ''
+      cp -R ./node_modules $out
+    '';
+  } // (if stringLength vendorSha256 > 0 then {
+    outputHash = vendorSha256;
+    outputHashAlgo = "sha256";
+    outputHashMode = "recursive";
+  } else
+    { }));
+in stdenv.mkDerivation (args // {
+  src = lib.cleanSourceWith {
+    filter = cleanSourceFilter;
+    src = args'.src;
+  };
+  nativeBuildInputs = nativeBuildInputs ++ [ makeWrapper ];
+  buildInputs = buildInputs ++ [ bun ];
+  dontConfigure = true;
+  npmDeps = node_modules;
+  installPhase = ''
+    output=$out/opt/${args'.pname}
+    mkdir -p $output
+    cp -r . $output
+    ln -s ${node_modules} $output/node_modules
+    mkdir -p $out/bin
+    makeWrapper ${bun}/bin/bun $out/bin/${args'.pname} --add-flags "run --cwd $output" \
+                --set PATH "$output/node_modules/.bin:${bun}/bin"
+  '';
+})
diff --git a/pkgs/build-support/bun/readme.md b/pkgs/build-support/bun/readme.md
new file mode 100644
index 000000000000..4a105048100e
--- /dev/null
+++ b/pkgs/build-support/bun/readme.md
@@ -0,0 +1,23 @@
+# Building a Bun project with nix
+
+[Here](../../test/bun/default.nix) is a very simple example of how to package a hono service in bun: 
+```nix
+pkgs.buildBunModules {
+  pname = "bun-hono-example";
+  version = "1.0.87";
+  vendorSha256 = "sha256-ne/9TOoH69/DAtbR0vzEMWy2yTc3F2mRJsOU7ANEGLs=";
+  src = ./.;
+}
+
+```
+Obviously `pname`, `version` and `src` are mandatory, where `vendorSha256` is the calculated hash of `node_modules`, left this empty if don't wish to verify vendor packages' integrity by nix, e.g. if you have `bun.lockb` already, which verify and lock all packages.
+
+Other optional attributes you can provide are:
+- `prod`: default to `true`, only install production dependencies using `bun install --production`, otherwise install all dependencies.
+- `bunlock`: default to `src + "./bun.lockb"`, please specify if you have bunlock in other location.
+
+Run the test:
+```
+nix-build -A tests.bun
+./result/bin/bun-hono-example start
+```
diff --git a/pkgs/test/bun b/pkgs/test/bun
new file mode 160000
index 000000000000..77aea159ca4d
--- /dev/null
+++ b/pkgs/test/bun
@@ -0,0 +1 @@
+Subproject commit 77aea159ca4df669d66df3246c1ec8965a32f836
diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
index 5d154d1630b6..b5c1530d56b9 100644
--- a/pkgs/test/default.nix
+++ b/pkgs/test/default.nix
@@ -99,4 +99,6 @@ with pkgs;
   };
 
   pkgs-lib = recurseIntoAttrs (import ../pkgs-lib/tests { inherit pkgs; });
+
+  bun = callPackage ./bun { };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ac2a36a257b2..a2bf35bc84fb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -39587,4 +39587,6 @@ with pkgs;
   udict = callPackage ../applications/misc/udict { };
 
   duden = callPackage ../applications/misc/duden { };
+
+  buildBunModules = callPackage ../build-support/bun { };
 }
