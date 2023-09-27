From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] workflows/flakehub-push: introduce
Date: Wed, 27 Sep 2023 14:07:54 +0000
Message-ID: <257651.patch.4882f1314b45@nixpkgs.nixlore.dev>
In-Reply-To: <257651@nixpkgs.nixlore.dev>
References: <257651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257651/commits/4882f1314b452971cd860b54e95766d739ba73da
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/flakehub-publish.yml | 53 ++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 .github/workflows/flakehub-publish.yml

diff --git a/.github/workflows/flakehub-publish.yml b/.github/workflows/flakehub-publish.yml
new file mode 100644
index 000000000000..dc262ae5e0de
--- /dev/null
+++ b/.github/workflows/flakehub-publish.yml
@@ -0,0 +1,53 @@
+name: "Publish every Git push to NixOS release branches to FlakeHub. nixos-unstable is 0.1.x, and nixos-yy.mm is 0.yymm.x."
+on:
+  push:
+    branches:
+        - nixos-**
+
+jobs:
+  flakehub-publish:
+    runs-on: "ubuntu-latest"
+    permissions:
+      id-token: "write"
+      contents: "read"
+    steps:
+      - uses: actions/github-script@v6
+        id: split
+        with:
+          script: |
+            "use strict";
+            const ref = context.ref;
+            if (!ref) {
+                console.log("ref is undefined in context:", context);
+                process.exit(1);
+            }
+            console.log(`Calculating the minor version for ${ref}`);
+            let regex = new RegExp(/^refs\/heads\/nixos-(?<version>([0-9]+\.[0-9]+)|unstable)$/);
+            let match = regex.exec(ref);
+            if (match && match.groups) {
+                const versionPart = match.groups.version;
+                if (versionPart) {
+                    const minorVersion = versionPart == "unstable" ? "1" : versionPart.replace('.', '');
+                    console.log(`Minor version part: ${minorVersion}`);
+                    core.setOutput("minorVersion", minorVersion);
+                }
+                else {
+                    console.log(`version part is undefined in matches:`, match.groups);
+                    process.exit(1);
+                }
+            }
+            else {
+                console.log(`Branch didn't match our publishable regex.`);
+                process.exit();
+            }
+      - uses: "actions/checkout@v3"
+        if: steps.split.outputs.minorVersion
+      - uses: "DeterminateSystems/nix-installer-action@main"
+        if: steps.split.outputs.minorVersion
+      - uses: "DeterminateSystems/flakehub-push@main"
+        if: steps.split.outputs.minorVersion
+        with:
+          name: "NixOS/nixpkgs"
+          rolling: true
+          visibility: "public"
+          rolling-minor: "${{ steps.split.outputs.minorVersion }}"
