From: "IanHollow" <72767437+IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] rea: preserve cancellation in the Darwin helper backport
Date: Sat, 12 Dec 2026 20:05:23 +0000
Message-ID: <601512.patch.e8de5a34dad8@nixpkgs.nixlore.dev>
In-Reply-To: <601512@nixpkgs.nixlore.dev>
References: <601512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601512/commits/e8de5a34dad82dca107c1a8f5e1bb654e2678d96
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212200523.xu9hXgwjZvb4gvo9k5mAuhULEeuC0daKxATs83qIQXM@z>

Assisted-by: Codex (gpt-6.2-sol)
---
 .../re/rea/prebuilt-darwin-helpers.patch      | 179 +++++++++++++++---
 1 file changed, 152 insertions(+), 27 deletions(-)

diff --git a/pkgs/by-name/re/rea/prebuilt-darwin-helpers.patch b/pkgs/by-name/re/rea/prebuilt-darwin-helpers.patch
index e60b99c4ef00..f288f3b40b9e 100644
--- a/pkgs/by-name/re/rea/prebuilt-darwin-helpers.patch
+++ b/pkgs/by-name/re/rea/prebuilt-darwin-helpers.patch
@@ -1,16 +1,26 @@
 diff --git a/src/native/NativeUiHelperRuntime.ts b/src/native/NativeUiHelperRuntime.ts
-index 454a4267b084..e07389fe5c49 100644
+index 454a4267b084..eb708380d41b 100644
 --- a/src/native/NativeUiHelperRuntime.ts
 +++ b/src/native/NativeUiHelperRuntime.ts
-@@ -4,6 +4,7 @@ import {
- } from "../resources/index.js";
- import { HOST_PLATFORM } from "../platform/HostPlatform.js";
- import { snapshotEnvironment } from "../process/snapshotEnvironment.js";
-+import { lstatSync } from "node:fs";
- import { mkdir, mkdtemp, rm, symlink } from "node:fs/promises";
- import { tmpdir } from "node:os";
+@@ -9,7 +9,16 @@ import { tmpdir } from "node:os";
  import { join } from "node:path";
-@@ -25,7 +26,11 @@ export interface NativeUiHelperRuntime {
+ import { fileURLToPath } from "node:url";
+ import { SWIFTC_INTERRUPT } from "../process/DarwinProcessRunTokenReader.js";
+-import { execFileOutput } from "../process/ExecFileOutput.js";
++import {
++  ExecFileOutputCancelledError,
++  execFileOutput,
++  execFileOutputFailure,
++  spawnCapacityExhausted,
++} from "../process/ExecFileOutput.js";
++import {
++  findPackagedDarwinHelper,
++  PackagedDarwinHelperError,
++} from "../process/packagedDarwinHelper.js";
+ import { safeParseJson } from "../domain/safeJson.js";
+ import { malformedInput } from "../domain/parseFailure.js";
+ import { DEFAULT_NATIVE_UI_DEADLINE_MS } from "../domain/native/nativeDeadlines.js";
+@@ -25,7 +34,11 @@ export interface NativeUiHelperRuntime {
    resources(): readonly string[];
  }
 
@@ -23,31 +33,93 @@ index 454a4267b084..e07389fe5c49 100644
  export const createNativeUiHelperRuntime = (
    environment: Readonly<NodeJS.ProcessEnv>,
    deadlineMs = DEFAULT_NATIVE_UI_DEADLINE_MS,
-@@ -49,6 +54,10 @@ export const createNativeUiHelperRuntime = (
+@@ -49,6 +62,9 @@ export const createNativeUiHelperRuntime = (
      }
    });
    const prepare = async (signal: AbortSignal): Promise<string> => {
-+    signal.throwIfAborted();
-+    if (lstatSync(packagedHelperPath, { throwIfNoEntry: false }) !== undefined)
-+      return packagedHelperPath;
++    const packaged = findPackagedDarwinHelper(packagedHelperPath);
++    if (packaged !== undefined) return packaged;
 +
      root = await mkdtemp(join(tmpdir(), "rea-native-ui-"));
      const output = join(root, "observer");
      const main = join(root, "main.swift");
+@@ -96,6 +112,7 @@ export const createNativeUiHelperRuntime = (
+         callerSignal === undefined
+           ? deadlineSignal
+           : AbortSignal.any([callerSignal, deadlineSignal]);
++      if (signal.aborted) throw new ExecFileOutputCancelledError(signal.reason);
+       preparation ??= prepare(signal);
+       const executable = await preparation;
+       const output = await execFileOutput(
+@@ -108,7 +125,16 @@ export const createNativeUiHelperRuntime = (
+           env: selectedEnvironment,
+           signal,
+         },
+-      );
++      ).catch((cause: unknown) => {
++        const failure = execFileOutputFailure(cause);
++        if (
++          executable === packagedHelperPath &&
++          failure?.spawnFailed === true &&
++          !spawnCapacityExhausted(failure)
++        )
++          throw new PackagedDarwinHelperError(executable, cause);
++        throw cause;
++      });
+       const parsed = safeParseJson(output.stdout);
+       if (!parsed.ok)
+         throw malformedInput(
+diff --git a/src/native/NativeUiObservation.ts b/src/native/NativeUiObservation.ts
+index 829b1112a545..50d8c4521cb0 100644
+--- a/src/native/NativeUiObservation.ts
++++ b/src/native/NativeUiObservation.ts
+@@ -27,6 +27,7 @@ import { ProviderAdapterError } from "../domain/providerAdapterError.js";
+ import { AnalysisError } from "../domain/analysisErrorBase.js";
+ import { analysisErrorWithCleanupDependencies } from "../domain/analysisErrorCleanup.js";
+ import { ExecFileOutputCancelledError } from "../process/ExecFileOutput.js";
++import { PackagedDarwinHelperError } from "../process/packagedDarwinHelper.js";
+ import { NativeUiCleanupError } from "./NativeUiCleanupError.js";
+ import { err, ok, type Result } from "../domain/result.js";
+ import {
+@@ -407,6 +408,22 @@ const observeWithHelper = async (
+         cause.code === "ETIMEDOUT"
+       )
+         return err({ error: interruption.deadlineFailure(operation) });
++      if (cause instanceof PackagedDarwinHelperError)
++        return err({
++          error: new ProviderAdapterError(
++            NATIVE_UI_PROVIDER_IDENTITY.id,
++            operation,
++            {
++              cause,
++              diagnostics: {
++                helper_path: cause.path,
++                reason: errorMessage(cause.cause),
++                remediation:
++                  "Reinstall REA for this host and verify the packaged macOS helper is executable.",
++              },
++            },
++          ),
++        });
+       return err({
+         error:
+           cause instanceof ExecFileOutputCancelledError
 diff --git a/src/process/DarwinProcessRunTokenReader.ts b/src/process/DarwinProcessRunTokenReader.ts
-index ad9cc0965d5b..e79d12739fb1 100644
+index ad9cc0965d5b..77a9b426e6e8 100644
 --- a/src/process/DarwinProcessRunTokenReader.ts
 +++ b/src/process/DarwinProcessRunTokenReader.ts
-@@ -8,7 +8,7 @@ import {
- } from "./ProcessInspectionCancellation.js";
+@@ -9,6 +9,10 @@ import {
  import { ProcessAdmissionError } from "./ProcessAdmissionError.js";
  import { mkdir, mkdtemp, rm } from "node:fs/promises";
--import { rmSync, writeSync } from "node:fs";
-+import { lstatSync, rmSync, writeSync } from "node:fs";
+ import { rmSync, writeSync } from "node:fs";
++import {
++  findPackagedDarwinHelper,
++  PackagedDarwinHelperError,
++} from "./packagedDarwinHelper.js";
  import { tmpdir } from "node:os";
  import { isAbsolute, join } from "node:path";
  import { fileURLToPath } from "node:url";
-@@ -121,6 +121,10 @@ const identityResponseSchema = z.strictObject({
+@@ -121,6 +125,10 @@ const identityResponseSchema = z.strictObject({
    ),
  });
 
@@ -58,20 +130,73 @@ index ad9cc0965d5b..e79d12739fb1 100644
  const sourceFiles = [
    fileURLToPath(
      new URL(
-@@ -600,6 +604,16 @@ export const createDarwinProcessRunTokenReader = (
+@@ -600,6 +608,17 @@ export const createDarwinProcessRunTokenReader = (
      const signal = operation.controller.signal;
      let operationRoot: ProcessReaderRoot | undefined;
      try {
++      if (signal.aborted || closed)
++        throw new ProcessOwnershipInspectionCancelled(signal.reason);
 +      // An installed helper belongs to the package, outside the cache and
 +      // the per-run root. Explicit toolchain selections still compile.
-+      if (
-+        options.compiler === undefined &&
-+        moduleCachePath === "" &&
-+        lstatSync(packagedHelperPath, { throwIfNoEntry: false }) !== undefined
-+      ) {
-+        executable = packagedHelperPath;
-+        return packagedHelperPath;
++      if (options.compiler === undefined && moduleCachePath === "") {
++        const packaged = findPackagedDarwinHelper(packagedHelperPath);
++        if (packaged !== undefined) {
++          executable = packaged;
++          return packaged;
++        }
 +      }
        if (
          compiler.kind === "swiftc" &&
          (!isAbsolute(compiler.executable) || !isAbsolute(compiler.sdkRoot))
+@@ -783,6 +802,10 @@ export const createDarwinProcessRunTokenReader = (
+     if (closed)
+       return Promise.reject(new ProcessAdmissionError("reader_closed"));
+     const execute = async (binary: string) => {
++      if (closed)
++        throw new ProcessOwnershipInspectionCancelled(
++          OwnerCancellation.ownerClosed,
++        );
+       const { stdout } = await execFileOutput(binary, arguments_, {
+         env: environment,
+         timeout: 15_000,
+@@ -799,6 +822,8 @@ export const createDarwinProcessRunTokenReader = (
+       try {
+         return await execute(binary);
+       } catch (cause: unknown) {
++        if (binary === packagedHelperPath && helperLaunchFailed(cause))
++          throw new PackagedDarwinHelperError(binary, cause);
+         if (!usedShared || !helperLaunchFailed(cause)) throw cause;
+         // The shared copy cannot run here, for example from a noexec home
+         // volume; this reader keeps its own helper from now on.
+diff --git a/src/process/packagedDarwinHelper.ts b/src/process/packagedDarwinHelper.ts
+new file mode 100644
+index 000000000000..0c0d6a5c5a30
+--- /dev/null
++++ b/src/process/packagedDarwinHelper.ts
+@@ -0,0 +1,26 @@
++import { accessSync, constants, statSync } from "node:fs";
++
++export class PackagedDarwinHelperError extends Error {
++  constructor(
++    readonly path: string,
++    cause: unknown,
++  ) {
++    super(
++      `Cannot use the packaged macOS helper at ${path}. Reinstall REA for this host.`,
++      { cause },
++    );
++  }
++}
++
++/** An absent optional helper leaves preparation to the compiler or cache. */
++export const findPackagedDarwinHelper = (path: string): string | undefined => {
++  try {
++    const file = statSync(path, { throwIfNoEntry: false });
++    if (file === undefined) return undefined;
++    if (!file.isFile()) throw new Error("Expected a regular executable file");
++    accessSync(path, constants.X_OK);
++    return path;
++  } catch (cause: unknown) {
++    throw new PackagedDarwinHelperError(path, cause);
++  }
++};
