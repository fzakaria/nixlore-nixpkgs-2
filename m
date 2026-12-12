From: "IanHollow" <72767437+IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] rea: build native helpers and split the skills output
Date: Sat, 12 Dec 2026 20:05:21 +0000
Message-ID: <601512.patch.4b895c342fa8@nixpkgs.nixlore.dev>
In-Reply-To: <601512@nixpkgs.nixlore.dev>
References: <601512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601512/commits/4b895c342fa88298570bf056e81bdd04d4c2ae67
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212200521.Ka3RRJkfsJkReSBVVmWpszU42Xl7b_YIO4Pb-yMmBiE@z>

Assisted-by: Codex (gpt-6.2-sol)
---
 pkgs/by-name/re/rea/darwin-helpers.nix        |  41 +++++++
 pkgs/by-name/re/rea/node-pty.nix              |  68 +++++++++++
 pkgs/by-name/re/rea/package.nix               | 106 +++++++++++++++---
 .../re/rea/prebuilt-darwin-helpers.patch      |  77 +++++++++++++
 pkgs/by-name/re/rea/smoke-test.mjs            |  84 ++++++++++++++
 pkgs/by-name/re/rea/smoke-test.nix            |  13 +++
 6 files changed, 376 insertions(+), 13 deletions(-)
 create mode 100644 pkgs/by-name/re/rea/darwin-helpers.nix
 create mode 100644 pkgs/by-name/re/rea/node-pty.nix
 create mode 100644 pkgs/by-name/re/rea/prebuilt-darwin-helpers.patch
 create mode 100644 pkgs/by-name/re/rea/smoke-test.mjs
 create mode 100644 pkgs/by-name/re/rea/smoke-test.nix

diff --git a/pkgs/by-name/re/rea/darwin-helpers.nix b/pkgs/by-name/re/rea/darwin-helpers.nix
new file mode 100644
index 0000000000000..a290e9152d480
--- /dev/null
+++ b/pkgs/by-name/re/rea/darwin-helpers.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  stdenv,
+  swift,
+  src,
+  version,
+}:
+
+stdenv.mkDerivation {
+  pname = "rea-darwin-helpers";
+  inherit src version;
+
+  strictDeps = true;
+  nativeBuildInputs = [ swift ];
+  dontConfigure = true;
+
+  buildPhase = ''
+    runHook preBuild
+    swiftc -O -parse-as-library \
+      bridge/process/ProcessRunTokenReader.swift \
+      bridge/process/ProcessRunTokenReaderMain.swift \
+      -o rea-process-token-reader
+
+    ln -s "$PWD/bridge/native/ReaNativeUI.swift" main.swift
+    swiftc -O bridge/native/NativeUIChildren.swift \
+      bridge/native/NativeUIValues.swift main.swift -o rea-native-ui
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 rea-process-token-reader "$out/bin/rea-process-token-reader"
+    install -Dm755 rea-native-ui "$out/bin/rea-native-ui"
+    runHook postInstall
+  '';
+
+  meta = {
+    license = lib.licenses.mit;
+    platforms = lib.platforms.darwin;
+  };
+}
diff --git a/pkgs/by-name/re/rea/node-pty.nix b/pkgs/by-name/re/rea/node-pty.nix
new file mode 100644
index 0000000000000..66ac8422e7534
--- /dev/null
+++ b/pkgs/by-name/re/rea/node-pty.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchurl,
+  nodejs_24,
+  node-gyp,
+  python3,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "rea-node-pty";
+  version = "1.1.0";
+
+  # The npm loader uses Lydell's fork version, which differs from
+  # the version of the Microsoft release with the same number.
+  src = fetchFromGitHub {
+    owner = "lydell";
+    repo = "node-pty";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-X4pPLcLm15Bb7ooYTGmhme/x0JWjAcEwy9YdFJkaRcg=";
+  };
+
+  # Use the headers from the fork's yarn.lock.
+  nodeAddonApi = fetchurl {
+    url = "https://registry.npmjs.org/node-addon-api/-/node-addon-api-7.1.0.tgz";
+    hash = "sha256-jmIfFQZ4sYMiXDlMD6ynM4OW60+mILRHuImV+JkK9SI=";
+  };
+
+  strictDeps = true;
+  nativeBuildInputs = [
+    nodejs_24
+    (node-gyp.override { nodejs = nodejs_24; })
+    python3
+  ];
+
+  configurePhase = ''
+    runHook preConfigure
+    node -e '
+      if (require("./package.json").forkVersion !== process.argv[1])
+        throw new Error("Unexpected PTY fork version");
+    ' "${finalAttrs.version}"
+    mkdir -p node_modules/node-addon-api
+    tar -xf "$nodeAddonApi" -C node_modules/node-addon-api --strip-components=1
+    runHook postConfigure
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+    node-gyp rebuild --nodedir=${nodejs_24} --arch=${stdenv.hostPlatform.node.arch}
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 build/Release/pty.node "$out/pty.node"
+    install -Dm644 LICENSE "$out/share/licenses/node-pty/LICENSE"
+    install -Dm644 node_modules/node-addon-api/LICENSE.md "$out/share/licenses/node-addon-api/LICENSE.md"
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    install -m755 build/Release/spawn-helper "$out/spawn-helper"
+  ''
+  + ''
+    runHook postInstall
+  '';
+
+  meta.license = lib.licenses.mit;
+})
diff --git a/pkgs/by-name/re/rea/package.nix b/pkgs/by-name/re/rea/package.nix
index e960ce2c01b0d..b25af4cb6ee7c 100644
--- a/pkgs/by-name/re/rea/package.nix
+++ b/pkgs/by-name/re/rea/package.nix
@@ -1,11 +1,24 @@
 {
   lib,
+  stdenv,
   buildNpmPackage,
+  callPackage,
   fetchFromGitHub,
-  nodejs,
+  nodejs_24,
+  procps,
   versionCheckHook,
 }:
 
+let
+  # Other Node platforms can still run REA's provider-independent commands.
+  withNativePty = builtins.elem stdenv.hostPlatform.system [
+    "aarch64-darwin"
+    "aarch64-linux"
+    "x86_64-darwin"
+    "x86_64-linux"
+  ];
+  nodePty = callPackage ./node-pty.nix { };
+in
 buildNpmPackage (finalAttrs: {
   pname = "rea";
   version = "7.1.0";
@@ -19,19 +32,17 @@ buildNpmPackage (finalAttrs: {
     hash = "sha256-z2vRwBQ5mYwGiCGNWqPXWOKd2KtoQuRBqfk5CVEopaU=";
   };
 
+  nodejs = nodejs_24;
   npmDepsHash = "sha256-j/9FPLiyrpq2ztrVIsyx3rjGds2c/hygSYfLvmSiyoY=";
 
+  # Frida's install script downloads a native binding. Preserve the locked
+  # platform dependencies used by PTY capture and XZ decoding.
   npmFlags = [ "--ignore-scripts" ];
 
-  postPatch = ''
-    substituteInPlace package.json \
-      --replace-fail '"node": "^22.23.4 || ^24.22.1 || >=26.12.1"' '"node": "^22.23.4 || ^24.21.0 || >=26.12.1"' \
-      --replace-fail '"prepack": "node scripts/prepack.mjs"' '"prepack": "true"' \
-      --replace-fail '"prepare": "node scripts/prepare.mjs"' '"prepare": "true"'
-
-    substituteInPlace src/domain/runtimeVersion.ts \
-      --replace-fail '"^22.23.4 || ^24.22.1 || >=26.12.1"' '"^22.23.4 || ^24.21.0 || >=26.12.1"'
+  # Remove this backport once the release supports packaged Swift helpers.
+  patches = lib.optional stdenv.hostPlatform.isDarwin ./prebuilt-darwin-helpers.patch;
 
+  postPatch = ''
     substituteInPlace scripts/run-typescript.mjs \
       --replace-fail '? "tsrs"' '? "typescript"'
   '';
@@ -40,21 +51,90 @@ buildNpmPackage (finalAttrs: {
 
   postBuild = ''
     npm run artifacts:skills
+    node scripts/generate-skill-metadata.mjs --check
   '';
 
-  npmPackFlags = [ "--ignore-scripts" ];
+  outputs = [
+    "out"
+    "skills"
+  ];
+
+  # A skills-only install is documentation and has no runtime closure.
+  outputChecks.skills.allowedReferences = [ ];
 
-  nativeInstallCheckInputs = [
-    versionCheckHook
+  makeWrapperArgs = lib.optionals stdenv.hostPlatform.isLinux [
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [ procps ])
   ];
+
+  postInstall = ''
+    packageRoot="$out/lib/node_modules/rea-agents"
+
+    rm -rf "$packageRoot/node_modules/frida"
+
+    mkdir -p "$skills/share/skills/rea"
+    mv "$packageRoot/skills/reverse-engineer-anything" "$skills/share/skills/rea/"
+    rmdir "$packageRoot/skills"
+    ln -s "$skills/share/skills/rea" "$packageRoot/skills"
+    install -Dm644 LICENSE "$skills/share/licenses/rea/LICENSE"
+  ''
+  + lib.optionalString withNativePty (
+    let
+      platformPty = "@lydell/node-pty-${stdenv.hostPlatform.node.platform}-${stdenv.hostPlatform.node.arch}";
+    in
+    ''
+      ptyRoot="$packageRoot/node_modules/${platformPty}"
+      node -e '
+        const [modules, platform, version] = process.argv.slice(1);
+        for (const name of ["@lydell/node-pty", platform]) {
+          const manifest = require(modules + "/" + name + "/package.json");
+          if (manifest.version !== version)
+            throw new Error(name + " version differs from the source-built PTY");
+        }
+      ' "$packageRoot/node_modules" "${platformPty}" "${nodePty.version}"
+
+      install -m755 ${nodePty}/pty.node "$ptyRoot/pty.node"
+      install -Dm644 ${nodePty}/share/licenses/node-pty/LICENSE \
+        "$out/share/licenses/node-pty/LICENSE"
+      install -Dm644 ${nodePty}/share/licenses/node-addon-api/LICENSE.md \
+        "$out/share/licenses/node-addon-api/LICENSE.md"
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      install -m755 ${nodePty}/spawn-helper "$ptyRoot/spawn-helper"
+    ''
+  )
+  + lib.optionalString stdenv.hostPlatform.isDarwin (
+    let
+      helpers = callPackage ./darwin-helpers.nix { inherit (finalAttrs) src version; };
+    in
+    ''
+      install -m755 ${helpers}/bin/rea-process-token-reader "$packageRoot/bridge/process/"
+      install -m755 ${helpers}/bin/rea-native-ui "$packageRoot/bridge/native/"
+    ''
+  );
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "--version";
-  doInstallCheck = true;
+  doInstallCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+
+  passthru.tests = lib.optionalAttrs withNativePty {
+    smoke = callPackage ./smoke-test.nix { rea = finalAttrs.finalPackage; };
+  };
 
   meta = {
     description = "Reverse engineer anything from the terminal or agent with one CLI and MCP server";
     homepage = "https://github.com/morluto/rea";
+    changelog = "https://github.com/morluto/rea/releases/tag/rea-agents-${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ johnrtitor ];
     mainProgram = "rea";
+    outputsToInstall = [ "out" ];
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      binaryBytecode # EVMole and other locked WASM assets.
+      binaryNativeCode # The locked @napi-rs/lzma platform binding.
+    ];
   };
 })
diff --git a/pkgs/by-name/re/rea/prebuilt-darwin-helpers.patch b/pkgs/by-name/re/rea/prebuilt-darwin-helpers.patch
new file mode 100644
index 0000000000000..e60b99c4ef00b
--- /dev/null
+++ b/pkgs/by-name/re/rea/prebuilt-darwin-helpers.patch
@@ -0,0 +1,77 @@
+diff --git a/src/native/NativeUiHelperRuntime.ts b/src/native/NativeUiHelperRuntime.ts
+index 454a4267b084..e07389fe5c49 100644
+--- a/src/native/NativeUiHelperRuntime.ts
++++ b/src/native/NativeUiHelperRuntime.ts
+@@ -4,6 +4,7 @@ import {
+ } from "../resources/index.js";
+ import { HOST_PLATFORM } from "../platform/HostPlatform.js";
+ import { snapshotEnvironment } from "../process/snapshotEnvironment.js";
++import { lstatSync } from "node:fs";
+ import { mkdir, mkdtemp, rm, symlink } from "node:fs/promises";
+ import { tmpdir } from "node:os";
+ import { join } from "node:path";
+@@ -25,7 +26,11 @@ export interface NativeUiHelperRuntime {
+   resources(): readonly string[];
+ }
+
+-/** Lazily compile one owned helper per observation/scenario and remove its compiler cache. */
++const packagedHelperPath = fileURLToPath(
++  new URL("../../bridge/native/rea-native-ui", import.meta.url),
++);
++
++/** Use the installed helper or lazily compile one in an owned temporary root. */
+ export const createNativeUiHelperRuntime = (
+   environment: Readonly<NodeJS.ProcessEnv>,
+   deadlineMs = DEFAULT_NATIVE_UI_DEADLINE_MS,
+@@ -49,6 +54,10 @@ export const createNativeUiHelperRuntime = (
+     }
+   });
+   const prepare = async (signal: AbortSignal): Promise<string> => {
++    signal.throwIfAborted();
++    if (lstatSync(packagedHelperPath, { throwIfNoEntry: false }) !== undefined)
++      return packagedHelperPath;
++
+     root = await mkdtemp(join(tmpdir(), "rea-native-ui-"));
+     const output = join(root, "observer");
+     const main = join(root, "main.swift");
+diff --git a/src/process/DarwinProcessRunTokenReader.ts b/src/process/DarwinProcessRunTokenReader.ts
+index ad9cc0965d5b..e79d12739fb1 100644
+--- a/src/process/DarwinProcessRunTokenReader.ts
++++ b/src/process/DarwinProcessRunTokenReader.ts
+@@ -8,7 +8,7 @@ import {
+ } from "./ProcessInspectionCancellation.js";
+ import { ProcessAdmissionError } from "./ProcessAdmissionError.js";
+ import { mkdir, mkdtemp, rm } from "node:fs/promises";
+-import { rmSync, writeSync } from "node:fs";
++import { lstatSync, rmSync, writeSync } from "node:fs";
+ import { tmpdir } from "node:os";
+ import { isAbsolute, join } from "node:path";
+ import { fileURLToPath } from "node:url";
+@@ -121,6 +121,10 @@ const identityResponseSchema = z.strictObject({
+   ),
+ });
+
++const packagedHelperPath = fileURLToPath(
++  new URL("../../bridge/process/rea-process-token-reader", import.meta.url),
++);
++
+ const sourceFiles = [
+   fileURLToPath(
+     new URL(
+@@ -600,6 +604,16 @@ export const createDarwinProcessRunTokenReader = (
+     const signal = operation.controller.signal;
+     let operationRoot: ProcessReaderRoot | undefined;
+     try {
++      // An installed helper belongs to the package, outside the cache and
++      // the per-run root. Explicit toolchain selections still compile.
++      if (
++        options.compiler === undefined &&
++        moduleCachePath === "" &&
++        lstatSync(packagedHelperPath, { throwIfNoEntry: false }) !== undefined
++      ) {
++        executable = packagedHelperPath;
++        return packagedHelperPath;
++      }
+       if (
+         compiler.kind === "swiftc" &&
+         (!isAbsolute(compiler.executable) || !isAbsolute(compiler.sdkRoot))
diff --git a/pkgs/by-name/re/rea/smoke-test.mjs b/pkgs/by-name/re/rea/smoke-test.mjs
new file mode 100644
index 0000000000000..66c7a3b7994dd
--- /dev/null
+++ b/pkgs/by-name/re/rea/smoke-test.mjs
@@ -0,0 +1,84 @@
+import assert from "node:assert/strict";
+import { spawnSync } from "node:child_process";
+import { accessSync, constants, realpathSync, writeFileSync } from "node:fs";
+import { createRequire } from "node:module";
+import { join } from "node:path";
+
+const [output, skills] = process.argv.slice(2);
+const packageRoot = join(output, "lib/node_modules/rea-agents");
+const requireFromRea = createRequire(join(packageRoot, "package.json"));
+const { version } = requireFromRea("./package.json");
+const env = { ...process.env, PATH: "", REA_MCP_INPUT_SCHEMA_PROFILE: "compact" };
+
+function run(name, args) {
+  const result = spawnSync(join(output, "bin", name), args, {
+    env,
+    encoding: "utf8",
+    timeout: 30_000,
+    maxBuffer: 8 * 1024 * 1024,
+  });
+  if (result.error) throw result.error;
+  assert.equal(result.status, 0, result.stderr || result.stdout);
+  return result.stdout;
+}
+
+for (const name of ["rea", "rea-agents"]) assert.equal(run(name, ["--version"]).trim(), version);
+
+const { Client } = requireFromRea("@modelcontextprotocol/client");
+const { StdioClientTransport } = requireFromRea("@modelcontextprotocol/client/stdio");
+const client = new Client({ name: "nixpkgs-smoke", version: "1" });
+const transport = new StdioClientTransport({
+  command: join(output, "bin/rea"),
+  args: ["mcp"],
+  env,
+});
+try {
+  await client.connect(transport, { timeout: 30_000 });
+  assert.equal(client.getServerVersion()?.version, version);
+  const { tools } = await client.listTools(undefined, { timeout: 30_000 });
+  assert.ok(tools.length > 0);
+} finally {
+  await client.close();
+}
+
+const skill = "share/skills/rea/reverse-engineer-anything";
+assert.equal(
+  realpathSync(join(packageRoot, "skills/reverse-engineer-anything")),
+  join(skills, skill),
+);
+accessSync(join(skills, skill, "SKILL.md"));
+accessSync(join(skills, skill, "references"));
+accessSync(join(skills, "share/licenses/rea/LICENSE"));
+assert.throws(() => requireFromRea.resolve("frida"), { code: "MODULE_NOT_FOUND" });
+
+const setup = JSON.parse(run("rea", ["setup", "--client", "codex", "--dry-run", "--json"]));
+assert.ok(setup.plannedActions.some(({ kind }) => kind === "install_skill"));
+
+const { compressSync, decompressSync } = requireFromRea("@napi-rs/lzma/xz");
+const sample = Buffer.from("REA packaging smoke test");
+assert.deepEqual(decompressSync(compressSync(sample)), sample);
+
+if (process.platform === "darwin") {
+  const pty = "@lydell/node-pty-darwin-" + process.arch;
+  accessSync(join(packageRoot, "node_modules", pty, "spawn-helper"), constants.X_OK);
+  accessSync(join(packageRoot, "bridge/process/rea-process-token-reader"), constants.X_OK);
+  accessSync(join(packageRoot, "bridge/native/rea-native-ui"), constants.X_OK);
+  env.DEVELOPER_DIR = join(process.env.HOME, "no-toolchain");
+}
+
+const scenario = join(process.env.HOME, "scenario.json");
+writeFileSync(
+  scenario,
+  JSON.stringify({
+    executable: process.execPath,
+    arguments: ["-e", "if (!process.stdout.isTTY) process.exit(1); console.log('nixpkgs-pty')"],
+    timeout_ms: 10_000,
+  }),
+);
+const { normalized_result: capture } = JSON.parse(
+  run("rea", ["capture-process", scenario, "--json"]),
+);
+assert.equal(capture.manifest.pty_backend, "node-pty");
+assert.equal(capture.exit.code, 0);
+assert.equal(capture.settlement.state, "quiesced");
+assert.match(capture.frames.map(({ data }) => data).join(""), /nixpkgs-pty/);
diff --git a/pkgs/by-name/re/rea/smoke-test.nix b/pkgs/by-name/re/rea/smoke-test.nix
new file mode 100644
index 0000000000000..c607e443e6cdc
--- /dev/null
+++ b/pkgs/by-name/re/rea/smoke-test.nix
@@ -0,0 +1,13 @@
+{
+  runCommand,
+  lib,
+  nodejs_24,
+  rea,
+}:
+
+runCommand "rea-smoke-test" { } ''
+  export HOME="$TMPDIR/home"
+  mkdir -p "$HOME"
+  ${lib.getExe nodejs_24} ${./smoke-test.mjs} ${rea} ${rea.skills}
+  touch "$out"
+''
