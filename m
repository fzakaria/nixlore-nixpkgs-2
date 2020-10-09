From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] fixup! WIP update.sh
Date: Fri, 09 Oct 2020 00:40:27 +0000
Message-ID: <100062.patch.66021fb9fc88@nixpkgs.nixlore.dev>
In-Reply-To: <100062@nixpkgs.nixlore.dev>
References: <100062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100062/commits/66021fb9fc88822f8987c81ffa1f3087ef373b81
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libwebrtc/process.js            | 81 +++++++++++++++++++
 .../development/libraries/libwebrtc/update.sh | 21 +++++
 2 files changed, 102 insertions(+)
 create mode 100644 pkgs/development/libraries/libwebrtc/process.js
 create mode 100644 pkgs/development/libraries/libwebrtc/update.sh

diff --git a/pkgs/development/libraries/libwebrtc/process.js b/pkgs/development/libraries/libwebrtc/process.js
new file mode 100644
index 000000000000..0f724b8e0241
--- /dev/null
+++ b/pkgs/development/libraries/libwebrtc/process.js
@@ -0,0 +1,81 @@
+'use strict'
+
+const fs = require('fs')
+const vm = require('vm')
+const depsFile = String(fs.readFileSync('./DEPS'))
+
+const path = require('path')
+
+const targetOS = 'linux' // TODO: mac support
+
+const processed = depsFile.replace(/#/g, '// ') + '\n deps;'
+
+const ctx = vm.createContext({})
+
+const script = new vm.Script(processed)
+const deps = script.runInContext(ctx)
+
+for (const id in deps) { // eslint-disable-line guard-for-in
+  const { condition } = deps[id]
+  if (condition && condition !== `checkout_${targetOS}`) {
+    delete deps[id]
+  }
+}
+
+let outScript = [`#!/bin/nix-shell
+#!nix-shell -p nix-prefetch-git jq
+
+set -xeuo pipefail
+
+write_nix() {
+  NIXFILE="$1"
+  shift
+  echo "$*" >> "$NIXFILE"
+}
+
+pipe_nix() {
+  NIXFILE="$1"
+  shift
+  cat >> "$NIXFILE"
+}
+
+`]
+
+function append (...stuff) {
+  outScript = outScript.concat(
+    stuff.reduce((out, add) => Array.isArray(add) ? out.concat(add) : out.concat([add]), [])
+  )
+}
+
+function writeNix (file, str) {
+  append(`write_nix "$${file}" "${str.replace(/"/g, '\\"').replace(/\${/g, '\\${')}"`)
+}
+
+function fetchGit (outPath, url) {
+  const varName = outPath.replace(/\//g, '_')
+
+  const [repo, checkout] = Array.isArray(url) ? url : url.split('@')
+  append(`HASH=$(nix-prefetch-git ${repo} ${checkout} | jq -r .sha256)`)
+  writeNix('SRC', `${varName} = fetchgit { url = "${repo}"; rev = "${checkout}"; sha256 = "$HASH" }`)
+  writeNix('CONFIGURE', `mkdir -p ${path.dirname(outPath)} && cp -rp \${${varName}} ${outPath}`)
+}
+
+for (const outPath in deps) { // eslint-disable-line guard-for-in
+  const dep = deps[outPath]
+
+  if (typeof dep === 'string') {
+    fetchGit(outPath, dep)
+    continue
+  }
+
+  if (dep.url) {
+    fetchGit(outPath, dep.url)
+    continue
+  }
+
+  console.log(dep)
+}
+
+console.log(outScript.join('\n'))
+
+fs.writeFileSync('./process.sh', outScript.join('\n'))
diff --git a/pkgs/development/libraries/libwebrtc/update.sh b/pkgs/development/libraries/libwebrtc/update.sh
new file mode 100644
index 000000000000..b11e44707bd4
--- /dev/null
+++ b/pkgs/development/libraries/libwebrtc/update.sh
@@ -0,0 +1,21 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -p curl nodejs wget
+
+set -xeuo pipefail
+
+COMMIT=$(cat default.nix | grep rev | grep "\".*\"" -o | sed "s|\"||g")
+
+DEPS_URL="https://github.com/open-webrtc-toolkit/owt-deps-webrtc/raw/$COMMIT/DEPS"
+wget "$DEPS_URL" -O DEPS
+
+export CONFIGURE=$(mktemp --suffix=.nix)
+export SRC=$(mktemp --suffix=.nix)
+
+node process.js
+bash process.sh
+
+cp "$CONFIGURE" configure
+cp "$SRC" src
+
+rm DEPS
+rm process.sh
