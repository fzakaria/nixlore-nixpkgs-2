From: "IanHollow" <72767437+IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] rea: resolve packaged ps from the Node entry point
Date: Sat, 12 Dec 2026 20:05:22 +0000
Message-ID: <601512.patch.739d5754fa14@nixpkgs.nixlore.dev>
In-Reply-To: <601512@nixpkgs.nixlore.dev>
References: <601512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601512/commits/739d5754fa14b5ce05d35da92bea5da84f2588f7
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212200522.tGELWJnRxb9ynB7vcDeIkNNhoG6sA4-25s6L8413df8@z>

Assisted-by: Codex (gpt-6.2-sol)
---
 pkgs/by-name/re/rea/package.nix    | 14 +++++++-------
 pkgs/by-name/re/rea/smoke-test.mjs | 20 ++++++++++++++------
 2 files changed, 21 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/re/rea/package.nix b/pkgs/by-name/re/rea/package.nix
index b25af4cb6ee7c..b39cea86c8049 100644
--- a/pkgs/by-name/re/rea/package.nix
+++ b/pkgs/by-name/re/rea/package.nix
@@ -45,6 +45,13 @@ buildNpmPackage (finalAttrs: {
   postPatch = ''
     substituteInPlace scripts/run-typescript.mjs \
       --replace-fail '? "tsrs"' '? "typescript"'
+  ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
+    # Setup registers Node and the REA script directly. Resolve ps for both entry points.
+    substituteInPlace src/process/systemPs.ts \
+      --replace-fail '  "/run/current-system/sw/bin/ps",' \
+      '  "/run/current-system/sw/bin/ps",
+        "${lib.getExe' procps "ps"}",'
   '';
 
   npmBuildScript = "compile";
@@ -62,13 +69,6 @@ buildNpmPackage (finalAttrs: {
   # A skills-only install is documentation and has no runtime closure.
   outputChecks.skills.allowedReferences = [ ];
 
-  makeWrapperArgs = lib.optionals stdenv.hostPlatform.isLinux [
-    "--prefix"
-    "PATH"
-    ":"
-    (lib.makeBinPath [ procps ])
-  ];
-
   postInstall = ''
     packageRoot="$out/lib/node_modules/rea-agents"
 
diff --git a/pkgs/by-name/re/rea/smoke-test.mjs b/pkgs/by-name/re/rea/smoke-test.mjs
index 66c7a3b7994dd..286fca9f80d28 100644
--- a/pkgs/by-name/re/rea/smoke-test.mjs
+++ b/pkgs/by-name/re/rea/smoke-test.mjs
@@ -6,12 +6,13 @@ import { join } from "node:path";
 
 const [output, skills] = process.argv.slice(2);
 const packageRoot = join(output, "lib/node_modules/rea-agents");
+const rea = join(output, "bin/rea");
 const requireFromRea = createRequire(join(packageRoot, "package.json"));
 const { version } = requireFromRea("./package.json");
 const env = { ...process.env, PATH: "", REA_MCP_INPUT_SCHEMA_PROFILE: "compact" };
 
-function run(name, args) {
-  const result = spawnSync(join(output, "bin", name), args, {
+function run(executable, args) {
+  const result = spawnSync(executable, args, {
     env,
     encoding: "utf8",
     timeout: 30_000,
@@ -22,13 +23,14 @@ function run(name, args) {
   return result.stdout;
 }
 
-for (const name of ["rea", "rea-agents"]) assert.equal(run(name, ["--version"]).trim(), version);
+for (const name of ["rea", "rea-agents"])
+  assert.equal(run(join(output, "bin", name), ["--version"]).trim(), version);
 
 const { Client } = requireFromRea("@modelcontextprotocol/client");
 const { StdioClientTransport } = requireFromRea("@modelcontextprotocol/client/stdio");
 const client = new Client({ name: "nixpkgs-smoke", version: "1" });
 const transport = new StdioClientTransport({
-  command: join(output, "bin/rea"),
+  command: rea,
   args: ["mcp"],
   env,
 });
@@ -51,7 +53,7 @@ accessSync(join(skills, skill, "references"));
 accessSync(join(skills, "share/licenses/rea/LICENSE"));
 assert.throws(() => requireFromRea.resolve("frida"), { code: "MODULE_NOT_FOUND" });
 
-const setup = JSON.parse(run("rea", ["setup", "--client", "codex", "--dry-run", "--json"]));
+const setup = JSON.parse(run(rea, ["setup", "--client", "codex", "--dry-run", "--json"]));
 assert.ok(setup.plannedActions.some(({ kind }) => kind === "install_skill"));
 
 const { compressSync, decompressSync } = requireFromRea("@napi-rs/lzma/xz");
@@ -75,8 +77,14 @@ writeFileSync(
     timeout_ms: 10_000,
   }),
 );
+// Exercise the same direct Node entry point that setup puts in MCP registrations.
 const { normalized_result: capture } = JSON.parse(
-  run("rea", ["capture-process", scenario, "--json"]),
+  run(process.execPath, [
+    join(packageRoot, "scripts/rea.mjs"),
+    "capture-process",
+    scenario,
+    "--json",
+  ]),
 );
 assert.equal(capture.manifest.pty_backend, "node-pty");
 assert.equal(capture.exit.code, 0);
