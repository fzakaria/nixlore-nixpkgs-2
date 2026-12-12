From: "IanHollow" <72767437+IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] rea: retain helper paths in malformed Darwin reply errors
Date: Sat, 12 Dec 2026 20:05:25 +0000
Message-ID: <601512.patch.424ab696e012@nixpkgs.nixlore.dev>
In-Reply-To: <601512@nixpkgs.nixlore.dev>
References: <601512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601512/commits/424ab696e01270b1fb12e69be77d0e16353c7f84
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (gpt-6.2-sol)
---
 .../re/rea/prebuilt-darwin-helpers.patch      | 119 ++++++++++++++++--
 1 file changed, 107 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/re/rea/prebuilt-darwin-helpers.patch b/pkgs/by-name/re/rea/prebuilt-darwin-helpers.patch
index 9f82da8dfe85..5503d9c6e717 100644
--- a/pkgs/by-name/re/rea/prebuilt-darwin-helpers.patch
+++ b/pkgs/by-name/re/rea/prebuilt-darwin-helpers.patch
@@ -1,8 +1,46 @@
+diff --git a/src/native/NativeUiHelperReply.ts b/src/native/NativeUiHelperReply.ts
+new file mode 100644
+index 000000000000..5a2d0e7907bb
+--- /dev/null
++++ b/src/native/NativeUiHelperReply.ts
+@@ -0,0 +1,32 @@
++import { z } from "zod";
++import { nativeUiSnapshotSchema } from "../domain/native/nativeUiObservation.js";
++import { PackagedDarwinHelperError } from "../process/packagedDarwinHelper.js";
++
++/** Carry the installed executable alongside its unvalidated reply. */
++export class PackagedNativeUiReply {
++  constructor(
++    readonly path: string,
++    readonly value: unknown,
++  ) {}
++}
++
++const responseSchema = z.discriminatedUnion("ok", [
++  z.strictObject({ ok: z.literal(true), result: nativeUiSnapshotSchema }),
++  z.strictObject({
++    ok: z.literal(false),
++    code: z.string(),
++    message: z.string(),
++    partial: nativeUiSnapshotSchema.optional(),
++  }),
++]);
++
++export const parseNativeUiHelperReply = (reply: unknown) => {
++  const packaged = reply instanceof PackagedNativeUiReply ? reply : undefined;
++  const parsed = responseSchema.safeParse(
++    packaged === undefined ? reply : packaged.value,
++  );
++  if (parsed.success) return parsed.data;
++  if (packaged !== undefined)
++    throw new PackagedDarwinHelperError(packaged.path, parsed.error);
++  throw parsed.error;
++};
 diff --git a/src/native/NativeUiHelperRuntime.ts b/src/native/NativeUiHelperRuntime.ts
-index 454a4267b084..8e85c1d62ab1 100644
+index 454a4267b084..b7e777b6ae57 100644
 --- a/src/native/NativeUiHelperRuntime.ts
 +++ b/src/native/NativeUiHelperRuntime.ts
-@@ -9,7 +9,16 @@ import { tmpdir } from "node:os";
+@@ -9,11 +9,21 @@ import { tmpdir } from "node:os";
  import { join } from "node:path";
  import { fileURLToPath } from "node:url";
  import { SWIFTC_INTERRUPT } from "../process/DarwinProcessRunTokenReader.js";
@@ -20,7 +58,12 @@ index 454a4267b084..8e85c1d62ab1 100644
  import { safeParseJson } from "../domain/safeJson.js";
  import { malformedInput } from "../domain/parseFailure.js";
  import { DEFAULT_NATIVE_UI_DEADLINE_MS } from "../domain/native/nativeDeadlines.js";
-@@ -25,7 +34,55 @@ export interface NativeUiHelperRuntime {
+ import type { NativeUiHelper } from "./NativeUiObservation.js";
++import { PackagedNativeUiReply } from "./NativeUiHelperReply.js";
+ import { NATIVE_UI_HELPER_MAX_BUFFER } from "./NativeUiOutputBudget.js";
+
+ export interface NativeUiHelperRuntime {
+@@ -25,7 +35,55 @@ export interface NativeUiHelperRuntime {
    resources(): readonly string[];
  }
 
@@ -77,7 +120,7 @@ index 454a4267b084..8e85c1d62ab1 100644
  export const createNativeUiHelperRuntime = (
    environment: Readonly<NodeJS.ProcessEnv>,
    deadlineMs = DEFAULT_NATIVE_UI_DEADLINE_MS,
-@@ -49,46 +106,11 @@ export const createNativeUiHelperRuntime = (
+@@ -49,46 +107,11 @@ export const createNativeUiHelperRuntime = (
      }
    });
    const prepare = async (signal: AbortSignal): Promise<string> => {
@@ -128,7 +171,7 @@ index 454a4267b084..8e85c1d62ab1 100644
    };
    const invoke: NativeUiHelper = (parameters, callerSignal) =>
      operations.run(async () => {
-@@ -96,6 +118,7 @@ export const createNativeUiHelperRuntime = (
+@@ -96,6 +119,7 @@ export const createNativeUiHelperRuntime = (
          callerSignal === undefined
            ? deadlineSignal
            : AbortSignal.any([callerSignal, deadlineSignal]);
@@ -136,7 +179,7 @@ index 454a4267b084..8e85c1d62ab1 100644
        preparation ??= prepare(signal);
        const executable = await preparation;
        const output = await execFileOutput(
-@@ -108,7 +131,22 @@ export const createNativeUiHelperRuntime = (
+@@ -108,15 +132,36 @@ export const createNativeUiHelperRuntime = (
            env: selectedEnvironment,
            signal,
          },
@@ -158,21 +201,64 @@ index 454a4267b084..8e85c1d62ab1 100644
 +        );
 +      });
        const parsed = safeParseJson(output.stdout);
-       if (!parsed.ok)
-         throw malformedInput(
+-      if (!parsed.ok)
+-        throw malformedInput(
++      if (!parsed.ok) {
++        const failure = malformedInput(
+           "native-ui-helper-output",
+           `Native helper returned invalid JSON: ${parsed.error}`,
+           { cause: parsed.cause },
+         );
+-      return parsed.value;
++        throw executable === packagedHelperPath
++          ? new PackagedDarwinHelperError(executable, failure)
++          : failure;
++      }
++      return executable === packagedHelperPath
++        ? new PackagedNativeUiReply(executable, parsed.value)
++        : parsed.value;
+     });
+   return {
+     invoke,
 diff --git a/src/native/NativeUiObservation.ts b/src/native/NativeUiObservation.ts
-index 829b1112a545..e848e66e1ab3 100644
+index 829b1112a545..b5d0f44df3a5 100644
 --- a/src/native/NativeUiObservation.ts
 +++ b/src/native/NativeUiObservation.ts
-@@ -27,6 +27,7 @@ import { ProviderAdapterError } from "../domain/providerAdapterError.js";
+@@ -14,7 +14,7 @@ import {
+ import {
+   nativeUiObservationInputSchema,
+   nativeUiScenarioInputSchema,
+-  nativeUiSnapshotSchema,
++  type nativeUiSnapshotSchema,
+   nativeUiResultSchema,
+ } from "../domain/native/nativeUiObservation.js";
+ import {
+@@ -27,6 +27,8 @@ import { ProviderAdapterError } from "../domain/providerAdapterError.js";
  import { AnalysisError } from "../domain/analysisErrorBase.js";
  import { analysisErrorWithCleanupDependencies } from "../domain/analysisErrorCleanup.js";
  import { ExecFileOutputCancelledError } from "../process/ExecFileOutput.js";
 +import { PackagedDarwinHelperError } from "../process/packagedDarwinHelper.js";
++import { parseNativeUiHelperReply } from "./NativeUiHelperReply.js";
  import { NativeUiCleanupError } from "./NativeUiCleanupError.js";
  import { err, ok, type Result } from "../domain/result.js";
  import {
-@@ -234,6 +235,29 @@ export const observeNativeUi = async (
+@@ -51,15 +53,6 @@ const passiveInputSchema = nativeUiObservationInputSchema.transform(
+ type NativeUiInput =
+   | z.output<typeof passiveInputSchema>
+   | z.output<typeof nativeUiScenarioInputSchema>;
+-const responseSchema = z.discriminatedUnion("ok", [
+-  z.strictObject({ ok: z.literal(true), result: nativeUiSnapshotSchema }),
+-  z.strictObject({
+-    ok: z.literal(false),
+-    code: z.string(),
+-    message: z.string(),
+-    partial: nativeUiSnapshotSchema.optional(),
+-  }),
+-]);
+ const initialSelectionFields = new Map<string, "pid" | "window_id">([
+   ["pid-not-application", "pid"],
+   ["target-mismatch", "pid"],
+@@ -234,6 +227,29 @@ export const observeNativeUi = async (
    }
  };
 
@@ -202,7 +288,16 @@ index 829b1112a545..e848e66e1ab3 100644
  const observeWithHelper = async (
    target: BinaryTarget,
    operation: NativeUiToolName,
-@@ -407,31 +431,23 @@ const observeWithHelper = async (
+@@ -304,7 +320,7 @@ const observeWithHelper = async (
+     const interrupted = interruption.error(operation);
+     if (interrupted !== undefined) return err({ error: interrupted });
+     try {
+-      const response = responseSchema.parse(
++      const response = parseNativeUiHelperReply(
+         await invoke(
+           {
+             pid: input.pid,
+@@ -407,31 +423,23 @@ const observeWithHelper = async (
          cause.code === "ETIMEDOUT"
        )
          return err({ error: interruption.deadlineFailure(operation) });
