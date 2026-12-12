From: "IanHollow" <72767437+IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] rea: sync the packaged Darwin helper backport
Date: Sat, 12 Dec 2026 20:05:24 +0000
Message-ID: <601512.patch.410b9897cd23@nixpkgs.nixlore.dev>
In-Reply-To: <601512@nixpkgs.nixlore.dev>
References: <601512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601512/commits/410b9897cd23739a8873556a7614a14504561567
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212200524.o957YuNz1fncY99pkLFvPG3-Sh_v85JTCOLY5sWDbFU@z>

Assisted-by: Codex (gpt-6.2-sol)
---
 .../re/rea/prebuilt-darwin-helpers.patch      | 272 +++++++++++++++---
 1 file changed, 233 insertions(+), 39 deletions(-)

diff --git a/pkgs/by-name/re/rea/prebuilt-darwin-helpers.patch b/pkgs/by-name/re/rea/prebuilt-darwin-helpers.patch
index f288f3b40b9e..9f82da8dfe85 100644
--- a/pkgs/by-name/re/rea/prebuilt-darwin-helpers.patch
+++ b/pkgs/by-name/re/rea/prebuilt-darwin-helpers.patch
@@ -1,5 +1,5 @@
 diff --git a/src/native/NativeUiHelperRuntime.ts b/src/native/NativeUiHelperRuntime.ts
-index 454a4267b084..eb708380d41b 100644
+index 454a4267b084..8e85c1d62ab1 100644
 --- a/src/native/NativeUiHelperRuntime.ts
 +++ b/src/native/NativeUiHelperRuntime.ts
 @@ -9,7 +9,16 @@ import { tmpdir } from "node:os";
@@ -20,7 +20,7 @@ index 454a4267b084..eb708380d41b 100644
  import { safeParseJson } from "../domain/safeJson.js";
  import { malformedInput } from "../domain/parseFailure.js";
  import { DEFAULT_NATIVE_UI_DEADLINE_MS } from "../domain/native/nativeDeadlines.js";
-@@ -25,7 +34,11 @@ export interface NativeUiHelperRuntime {
+@@ -25,7 +34,55 @@ export interface NativeUiHelperRuntime {
    resources(): readonly string[];
  }
 
@@ -29,11 +29,55 @@ index 454a4267b084..eb708380d41b 100644
 +  new URL("../../bridge/native/rea-native-ui", import.meta.url),
 +);
 +
++const compileNativeUiHelper = async (
++  root: string,
++  environment: Readonly<NodeJS.ProcessEnv>,
++  deadlineMs: number,
++  signal: AbortSignal,
++): Promise<string> => {
++  const output = join(root, "observer");
++  const main = join(root, "main.swift");
++  await symlink(
++    fileURLToPath(
++      new URL("../../bridge/native/ReaNativeUI.swift", import.meta.url),
++    ),
++    main,
++  );
++  // Keep swiftc's intermediate objects inside the removable root.
++  const compilerTemporary = join(root, "tmp");
++  await mkdir(compilerTemporary);
++  await execFileOutput(
++    "/usr/bin/xcrun",
++    [
++      "swiftc",
++      "-module-cache-path",
++      join(root, "modules"),
++      fileURLToPath(
++        new URL("../../bridge/native/NativeUIChildren.swift", import.meta.url),
++      ),
++      fileURLToPath(
++        new URL("../../bridge/native/NativeUIValues.swift", import.meta.url),
++      ),
++      main,
++      "-o",
++      output,
++    ],
++    {
++      timeout: deadlineMs,
++      maxBuffer: 1024 * 1024,
++      stopSignal: SWIFTC_INTERRUPT,
++      env: { ...environment, TMPDIR: compilerTemporary },
++      signal,
++    },
++  );
++  return output;
++};
++
 +/** Use the installed helper or lazily compile one in an owned temporary root. */
  export const createNativeUiHelperRuntime = (
    environment: Readonly<NodeJS.ProcessEnv>,
    deadlineMs = DEFAULT_NATIVE_UI_DEADLINE_MS,
-@@ -49,6 +62,9 @@ export const createNativeUiHelperRuntime = (
+@@ -49,46 +106,11 @@ export const createNativeUiHelperRuntime = (
      }
    });
    const prepare = async (signal: AbortSignal): Promise<string> => {
@@ -41,9 +85,50 @@ index 454a4267b084..eb708380d41b 100644
 +    if (packaged !== undefined) return packaged;
 +
      root = await mkdtemp(join(tmpdir(), "rea-native-ui-"));
-     const output = join(root, "observer");
-     const main = join(root, "main.swift");
-@@ -96,6 +112,7 @@ export const createNativeUiHelperRuntime = (
+-    const output = join(root, "observer");
+-    const main = join(root, "main.swift");
+-    await symlink(
+-      fileURLToPath(
+-        new URL("../../bridge/native/ReaNativeUI.swift", import.meta.url),
+-      ),
+-      main,
+-    );
+-    // Keep swiftc's intermediate objects inside the removable root.
+-    const compilerTemporary = join(root, "tmp");
+-    await mkdir(compilerTemporary);
+-    await execFileOutput(
+-      "/usr/bin/xcrun",
+-      [
+-        "swiftc",
+-        "-module-cache-path",
+-        join(root, "modules"),
+-        fileURLToPath(
+-          new URL(
+-            "../../bridge/native/NativeUIChildren.swift",
+-            import.meta.url,
+-          ),
+-        ),
+-        fileURLToPath(
+-          new URL("../../bridge/native/NativeUIValues.swift", import.meta.url),
+-        ),
+-        main,
+-        "-o",
+-        output,
+-      ],
+-      {
+-        timeout: deadlineMs,
+-        maxBuffer: 1024 * 1024,
+-        stopSignal: SWIFTC_INTERRUPT,
+-        env: { ...selectedEnvironment, TMPDIR: compilerTemporary },
+-        signal,
+-      },
+-    );
+-    return output;
++    return compileNativeUiHelper(root, selectedEnvironment, deadlineMs, signal);
+   };
+   const invoke: NativeUiHelper = (parameters, callerSignal) =>
+     operations.run(async () => {
+@@ -96,6 +118,7 @@ export const createNativeUiHelperRuntime = (
          callerSignal === undefined
            ? deadlineSignal
            : AbortSignal.any([callerSignal, deadlineSignal]);
@@ -51,26 +136,32 @@ index 454a4267b084..eb708380d41b 100644
        preparation ??= prepare(signal);
        const executable = await preparation;
        const output = await execFileOutput(
-@@ -108,7 +125,16 @@ export const createNativeUiHelperRuntime = (
+@@ -108,7 +131,22 @@ export const createNativeUiHelperRuntime = (
            env: selectedEnvironment,
            signal,
          },
 -      );
 +      ).catch((cause: unknown) => {
-+        const failure = execFileOutputFailure(cause);
 +        if (
-+          executable === packagedHelperPath &&
-+          failure?.spawnFailed === true &&
-+          !spawnCapacityExhausted(failure)
++          executable !== packagedHelperPath ||
++          cause instanceof ExecFileOutputCancelledError
 +        )
++          throw cause;
++        const failure = execFileOutputFailure(cause);
++        if (failure === undefined || failure.code === "ETIMEDOUT") throw cause;
++        if (failure.spawnFailed === true && !spawnCapacityExhausted(failure))
 +          throw new PackagedDarwinHelperError(executable, cause);
-+        throw cause;
++        throw new PackagedDarwinHelperError(
++          executable,
++          cause,
++          "Check the reported helper error, host resources, and macOS permissions.",
++        );
 +      });
        const parsed = safeParseJson(output.stdout);
        if (!parsed.ok)
          throw malformedInput(
 diff --git a/src/native/NativeUiObservation.ts b/src/native/NativeUiObservation.ts
-index 829b1112a545..50d8c4521cb0 100644
+index 829b1112a545..e848e66e1ab3 100644
 --- a/src/native/NativeUiObservation.ts
 +++ b/src/native/NativeUiObservation.ts
 @@ -27,6 +27,7 @@ import { ProviderAdapterError } from "../domain/providerAdapterError.js";
@@ -81,31 +172,86 @@ index 829b1112a545..50d8c4521cb0 100644
  import { NativeUiCleanupError } from "./NativeUiCleanupError.js";
  import { err, ok, type Result } from "../domain/result.js";
  import {
-@@ -407,6 +408,22 @@ const observeWithHelper = async (
+@@ -234,6 +235,29 @@ export const observeNativeUi = async (
+   }
+ };
+
++const nativeUiHelperDiagnostics = (
++  backend: NativeUiBackend,
++  cause: unknown,
++) => {
++  if (cause instanceof PackagedDarwinHelperError)
++    return {
++      helper_path: cause.path,
++      reason: errorMessage(cause.cause),
++      remediation: cause.remediation,
++    };
++  return {
++    helper_path:
++      backend === "windows"
++        ? "native/windows/build/rea-windows-x64.node"
++        : helper,
++    reason: errorMessage(cause),
++    remediation:
++      backend === "windows"
++        ? "Windows native UI observation failed, timed out, or returned malformed capture data; verify bundled Windows native controls, UI Automation availability, and matching target privileges"
++        : "Native helper failed, timed out, or returned malformed capture data; install compatible Xcode command-line tools and inspect local OS permissions",
++  };
++};
++
+ const observeWithHelper = async (
+   target: BinaryTarget,
+   operation: NativeUiToolName,
+@@ -407,31 +431,23 @@ const observeWithHelper = async (
          cause.code === "ETIMEDOUT"
        )
          return err({ error: interruption.deadlineFailure(operation) });
-+      if (cause instanceof PackagedDarwinHelperError)
++      if (cause instanceof ExecFileOutputCancelledError)
 +        return err({
-+          error: new ProviderAdapterError(
-+            NATIVE_UI_PROVIDER_IDENTITY.id,
-+            operation,
-+            {
-+              cause,
-+              diagnostics: {
-+                helper_path: cause.path,
-+                reason: errorMessage(cause.cause),
-+                remediation:
-+                  "Reinstall REA for this host and verify the packaged macOS helper is executable.",
-+              },
-+            },
-+          ),
++          error:
++            (signal.aborted && cause.cause === signal.reason
++              ? interruption.error(operation)
++              : undefined) ??
++            cancelledBy(operation, carriedReason(cause.cause)),
 +        });
        return err({
-         error:
-           cause instanceof ExecFileOutputCancelledError
+-        error:
+-          cause instanceof ExecFileOutputCancelledError
+-            ? ((signal.aborted && cause.cause === signal.reason
+-                ? interruption.error(operation)
+-                : undefined) ??
+-              cancelledBy(operation, carriedReason(cause.cause)))
+-            : new ProviderAdapterError(
+-                NATIVE_UI_PROVIDER_IDENTITY.id,
+-                operation,
+-                {
+-                  cause,
+-                  diagnostics: {
+-                    helper_path:
+-                      backend === "windows"
+-                        ? "native/windows/build/rea-windows-x64.node"
+-                        : helper,
+-                    reason: errorMessage(cause),
+-                    remediation:
+-                      backend === "windows"
+-                        ? "Windows native UI observation failed, timed out, or returned malformed capture data; verify bundled Windows native controls, UI Automation availability, and matching target privileges"
+-                        : "Native helper failed, timed out, or returned malformed capture data; install compatible Xcode command-line tools and inspect local OS permissions",
+-                  },
+-                },
+-              ),
++        error: new ProviderAdapterError(
++          NATIVE_UI_PROVIDER_IDENTITY.id,
++          operation,
++          {
++            cause,
++            diagnostics: nativeUiHelperDiagnostics(backend, cause),
++          },
++        ),
+       });
+     }
+   };
 diff --git a/src/process/DarwinProcessRunTokenReader.ts b/src/process/DarwinProcessRunTokenReader.ts
-index ad9cc0965d5b..77a9b426e6e8 100644
+index ad9cc0965d5b..4d2219d41060 100644
 --- a/src/process/DarwinProcessRunTokenReader.ts
 +++ b/src/process/DarwinProcessRunTokenReader.ts
 @@ -9,6 +9,10 @@ import {
@@ -130,12 +276,22 @@ index ad9cc0965d5b..77a9b426e6e8 100644
  const sourceFiles = [
    fileURLToPath(
      new URL(
-@@ -600,6 +608,17 @@ export const createDarwinProcessRunTokenReader = (
+@@ -594,12 +602,27 @@ export const createDarwinProcessRunTokenReader = (
+       throw primary.withCleanupFailure(cleanup, target);
+     }
+   };
++  const assertCompilationActive = (signal: AbortSignal): void => {
++    if (signal.aborted || closed)
++      throw new ProcessOwnershipInspectionCancelled(signal.reason);
++  };
++
+   const runCompilation = async (
+     operation: ProcessReaderCompilation,
+   ): Promise<string> => {
      const signal = operation.controller.signal;
      let operationRoot: ProcessReaderRoot | undefined;
      try {
-+      if (signal.aborted || closed)
-+        throw new ProcessOwnershipInspectionCancelled(signal.reason);
++      assertCompilationActive(signal);
 +      // An installed helper belongs to the package, outside the cache and
 +      // the per-run root. Explicit toolchain selections still compile.
 +      if (options.compiler === undefined && moduleCachePath === "") {
@@ -148,6 +304,44 @@ index ad9cc0965d5b..77a9b426e6e8 100644
        if (
          compiler.kind === "swiftc" &&
          (!isAbsolute(compiler.executable) || !isAbsolute(compiler.sdkRoot))
+@@ -611,8 +634,7 @@ export const createDarwinProcessRunTokenReader = (
+       const cached = bypassCache
+         ? undefined
+         : await helperCache?.lookup(signal);
+-      if (signal.aborted || closed)
+-        throw new ProcessOwnershipInspectionCancelled(signal.reason);
++      assertCompilationActive(signal);
+       // A verified shared entry needs no per-run root and is never removed.
+       if (cached?.kind === "hit") {
+         sharedExecutable = cached.executable;
+@@ -627,8 +649,7 @@ export const createDarwinProcessRunTokenReader = (
+       root = allocatedRoot;
+       process.once("exit", cleanupAtExit);
+       exitCleanupInstalled = true;
+-      if (signal.aborted || closed)
+-        throw new ProcessOwnershipInspectionCancelled(signal.reason);
++      assertCompilationActive(signal);
+       const output = join(operationRoot.path, "reader");
+       // swiftc keeps intermediate objects under TMPDIR, so keep them inside
+       // the root that cleanup removes.
+@@ -664,15 +685,13 @@ export const createDarwinProcessRunTokenReader = (
+         rethrowProcessOwnershipInspectionFailure(cause);
+         throw compilerInspectionError(cause, compilerTimeoutMs, compiler);
+       }
+-      if (signal.aborted || closed)
+-        throw new ProcessOwnershipInspectionCancelled(signal.reason);
++      assertCompilationActive(signal);
+       // The per-run root stays owned until close even when the shared copy runs.
+       const shared =
+         cached?.kind === "miss"
+           ? await helperCache?.publish(cached.key, output, signal)
+           : undefined;
+-      if (signal.aborted || closed)
+-        throw new ProcessOwnershipInspectionCancelled(signal.reason);
++      assertCompilationActive(signal);
+       perRunExecutable = output;
+       sharedExecutable = shared;
+       executable = shared ?? output;
 @@ -783,6 +802,10 @@ export const createDarwinProcessRunTokenReader = (
      if (closed)
        return Promise.reject(new ProcessAdmissionError("reader_closed"));
@@ -170,7 +364,7 @@ index ad9cc0965d5b..77a9b426e6e8 100644
          // volume; this reader keeps its own helper from now on.
 diff --git a/src/process/packagedDarwinHelper.ts b/src/process/packagedDarwinHelper.ts
 new file mode 100644
-index 000000000000..0c0d6a5c5a30
+index 000000000000..8e6628cf3acb
 --- /dev/null
 +++ b/src/process/packagedDarwinHelper.ts
 @@ -0,0 +1,26 @@
@@ -180,11 +374,11 @@ index 000000000000..0c0d6a5c5a30
 +  constructor(
 +    readonly path: string,
 +    cause: unknown,
++    readonly remediation = "Reinstall REA for this host.",
 +  ) {
-+    super(
-+      `Cannot use the packaged macOS helper at ${path}. Reinstall REA for this host.`,
-+      { cause },
-+    );
++    super(`Cannot use the packaged macOS helper at ${path}. ${remediation}`, {
++      cause,
++    });
 +  }
 +}
 +
