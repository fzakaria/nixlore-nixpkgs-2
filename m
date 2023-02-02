From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prefetch-yarn-deps: add `fixup-yarn-lock` command to fixup a yarn.lock
Date: Thu, 02 Feb 2023 21:23:36 +0000
Message-ID: <214062.c1414391491@nixpkgs.nixlore.dev>
In-Reply-To: <214062@nixpkgs.nixlore.dev>
References: <214062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214062#issuecomment-1414391491
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only common code really is `urlToName`, so I could factor that out into a separate file in addition to the fixup code and create two binaries in the `prefetch-yarn-deps` derivation (this would duplicate entrypoint code between `index.js` and `fixup.js`, but that's not too bad I guess)

Is that something like what you were thinking @yu-re-ka?

Thanks for the feedback!

potential-refactor.patch
```diff
diff --git a/pkgs/build-support/node/fetch-yarn-deps/default.nix b/pkgs/build-support/node/fetch-yarn-deps/default.nix
index 4cf2507706a..f3b5a6bd163 100644
--- a/pkgs/build-support/node/fetch-yarn-deps/default.nix
+++ b/pkgs/build-support/node/fetch-yarn-deps/default.nix
@@ -21,8 +21,8 @@ in {
       mkdir libexec
       tar --strip-components=1 -xf ${yarnpkg-lockfile-tar} package/index.js
       mv index.js libexec/yarnpkg-lockfile.js
-      cp ${./index.js} libexec/index.js
-      patchShebangs libexec/index.js
+      cp ${./.}/*.js libexec/
+      patchShebangs libexec
 
       runHook postBuild
     '';
@@ -34,6 +34,7 @@ in {
       cp -r libexec $out
       makeWrapper $out/libexec/index.js $out/bin/prefetch-yarn-deps \
         --prefix PATH : ${lib.makeBinPath [ coreutils nix-prefetch-git nix ]}
+      makeWrapper $out/libexec/fixup.js $out/bin/fixup-yarn-lock
 
       runHook postInstall
     '';
diff --git a/pkgs/build-support/node/fetch-yarn-deps/fixup.js b/pkgs/build-support/node/fetch-yarn-deps/fixup.js
new file mode 100755
index 00000000000..6f22d8fb2dc
--- /dev/null
+++ b/pkgs/build-support/node/fetch-yarn-deps/fixup.js
@@ -0,0 +1,72 @@
+#!/usr/bin/env node
+'use strict'
+
+const fs = require('fs')
+const process = require('process')
+const lockfile = require('./yarnpkg-lockfile.js')
+const urlToName = require('./urlToName.js')
+
+const fixupYarnLock = async (lockContents, verbose) => {
+    const lockData = lockfile.parse(lockContents)
+
+    const fixedData = Object.fromEntries(
+        Object.entries(lockData.object)
+        .map(([dep, pkg]) => {
+            const [ url, sha1 ] = pkg.resolved.split("#", 2)
+
+            if (sha1 || url.startsWith("https://codeload.github.com")) {
+                if (verbose) console.log(`Removing integrity for git dependency ${dep}`)
+                delete pkg.integrity
+            }
+
+            if (verbose) console.log(`Rewriting URL ${url} for dependency ${dep}`)
+            pkg.resolved = urlToName(url)
+
+            return [dep, pkg]
+        })
+    )
+
+    await fs.promises.writeFile('yarn.lock', lockfile.stringify(fixedData))
+    if (verbose) console.log('Done')
+}
+
+const showUsage = async () => {
+	process.stderr.write(`
+syntax: fixup-yarn-lock [path to yarn.lock] [options]
+
+Options:
+  -h --help         Show this help
+  -v --verbose      Verbose output
+`)
+	process.exit(1)
+}
+
+const main = async () => {
+	const args = process.argv.slice(2)
+	let next, lockFile, verbose
+	while (next = args.shift()) {
+		if (next == '--verbose' || next == '-v') {
+			verbose = true
+		} else if (next == '--help' || next == '-h') {
+			showUsage()
+		} else if (!lockFile) {
+			lockFile = next
+		} else {
+			showUsage()
+		}
+	}
+	let lockContents
+	try {
+		lockContents = await fs.promises.readFile(lockFile || 'yarn.lock', 'utf-8')
+	} catch {
+		showUsage()
+	}
+
+	await fixupYarnLock(lockContents, verbose)
+}
+
+main()
+	.catch(e => {
+		console.error(e)
+		process.exit(1)
+	})
diff --git a/pkgs/build-support/node/fetch-yarn-deps/index.js b/pkgs/build-support/node/fetch-yarn-deps/index.js
index 93f897a3a1b..4abc79b1e29 100755
--- a/pkgs/build-support/node/fetch-yarn-deps/index.js
+++ b/pkgs/build-support/node/fetch-yarn-deps/index.js
@@ -10,6 +10,7 @@ const path = require('path')
 const lockfile = require('./yarnpkg-lockfile.js')
 const { promisify } = require('util')
 const url = require('url')
+const urlToName = require('./urlToName.js')
 
 const execFile = promisify(child_process.execFile)
 
@@ -19,20 +20,6 @@ const exec = async (...args) => {
 	return res
 }
 
-// This has to match the logic in pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/urlToName.js
-// so that fixup_yarn_lock produces the same paths
-const urlToName = url => {
-	const isCodeloadGitTarballUrl = url.startsWith('https://codeload.github.com/') && url.includes('/tar.gz/')
-
-	if (url.startsWith('git+') || isCodeloadGitTarballUrl) {
-		return path.basename(url)
-	} else {
-		return url
-			.replace(/https:\/\/(.)*(.com)\//g, '') // prevents having long directory names
-			.replace(/[@/%:-]/g, '_') // replace @ and : and - and % characters with underscore
-	}
-}
-
 const downloadFileHttps = (fileName, url, expectedHash, hashType = 'sha1') => {
 	return new Promise((resolve, reject) => {
 		https.get(url, (res) => {
@@ -144,30 +131,6 @@ const prefetchYarnDeps = async (lockContents, verbose) => {
 	if (verbose) console.log('Done')
 }
 
-const fixupYarnLock = async (lockContents, verbose) => {
-    const lockData = lockfile.parse(lockContents)
-
-    const fixedData = Object.fromEntries(
-        Object.entries(lockData.object)
-        .map(([dep, pkg]) => {
-            const [ url, sha1 ] = pkg.resolved.split("#", 2)
-
-            if (sha1 || url.startsWith("https://codeload.github.com")) {
-                if (verbose) console.log(`Removing integrity for git dependency ${dep}`)
-                delete pkg.integrity
-            }
-
-            if (verbose) console.log(`Rewriting URL ${url} for dependency ${dep}`)
-            pkg.resolved = urlToName(url)
-
-            return [dep, pkg]
-        })
-    )
-
-    await fs.promises.writeFile('yarn.lock', lockfile.stringify(fixedData))
-    if (verbose) console.log('Done')
-}
-
 const showUsage = async () => {
 	process.stderr.write(`
 syntax: prefetch-yarn-deps [path to yarn.lock] [options]
@@ -176,19 +139,16 @@ Options:
   -h --help         Show this help
   -v --verbose      Verbose output
   --builder         Only perform the download to current directory, then exit
-  --fixup-lockfile  Perform fixup on lockfile, then exit
 `)
 	process.exit(1)
 }
 
 const main = async () => {
 	const args = process.argv.slice(2)
-	let next, lockFile, verbose, isBuilder, fixupLockfile
+	let next, lockFile, verbose, isBuilder
 	while (next = args.shift()) {
 		if (next == '--builder') {
 			isBuilder = true
-		} else if (next == '--fixup-lockfile') {
-			fixupLockfile = true
 		} else if (next == '--verbose' || next == '-v') {
 			verbose = true
 		} else if (next == '--help' || next == '-h') {
@@ -206,9 +166,7 @@ const main = async () => {
 		showUsage()
 	}
 
-	if (fixupLockfile) {
-		await fixupYarnLock(lockContents, verbose)
-	} else if (isBuilder) {
+	if (isBuilder) {
 		await prefetchYarnDeps(lockContents, verbose)
 	} else {
 		const { stdout: tmpDir } = await exec('mktemp', [ '-d' ])
diff --git a/pkgs/build-support/node/fetch-yarn-deps/urlToName.js b/pkgs/build-support/node/fetch-yarn-deps/urlToName.js
new file mode 100644
index 00000000000..8238b15530f
--- /dev/null
+++ b/pkgs/build-support/node/fetch-yarn-deps/urlToName.js
@@ -0,0 +1,17 @@
+const path = require('path')
+
+// This has to match the logic in pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/urlToName.js
+// so that fixup_yarn_lock produces the same paths
+const urlToName = url => {
+	const isCodeloadGitTarballUrl = url.startsWith('https://codeload.github.com/') && url.includes('/tar.gz/')
+
+	if (url.startsWith('git+') || isCodeloadGitTarballUrl) {
+		return path.basename(url)
+	} else {
+		return url
+			.replace(/https:\/\/(.)*(.com)\//g, '') // prevents having long directory names
+			.replace(/[@/%:-]/g, '_') // replace @ and : and - and % characters with underscore
+	}
+}
+
+module.exports = urlToName;
```
