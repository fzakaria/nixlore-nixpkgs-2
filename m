From: "kleinbem" <martin.kleinberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pi-acp: 0.0.35 -> 0.0.36
Date: Sat, 12 Dec 2026 23:46:34 +0000
Message-ID: <601597.patch.4116db8be71c@nixpkgs.nixlore.dev>
In-Reply-To: <601597@nixpkgs.nixlore.dev>
References: <601597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601597/commits/4116db8be71c6f1fd07727500da352d8dde7e993
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/svkozak/pi-acp/releases/tag/v0.0.36

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/pi/pi-acp/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/pi/pi-acp/package.nix b/pkgs/by-name/pi/pi-acp/package.nix
index 3dd02e2edea7..65fd9c06518f 100644
--- a/pkgs/by-name/pi/pi-acp/package.nix
+++ b/pkgs/by-name/pi/pi-acp/package.nix
@@ -9,7 +9,7 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "pi-acp";
-  version = "0.0.35";
+  version = "0.0.36";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -18,10 +18,10 @@ buildNpmPackage (finalAttrs: {
     owner = "svkozak";
     repo = "pi-acp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/5ga4YEi5GZ95ru+9gDpXp9iWVqmLeInIHddskO4uXg=";
+    hash = "sha256-a/96CITPWY0EablzibxhbD3H4QYusWFBbo1nSz0YZKs=";
   };
 
-  npmDepsHash = "sha256-BtLtlL0zpoOzN094Wf9GZrpfQm4eVpcITzMxfEeMpKI=";
+  npmDepsHash = "sha256-15pACGGJYxTnlfsfsWmKh7gNx5wHyNSWYNXRIfruthw=";
 
   postPatch = ''
     # Run pi from nixpkgs unless PI_ACP_PI_COMMAND says otherwise. In the source rather than a
@@ -30,9 +30,6 @@ buildNpmPackage (finalAttrs: {
       --replace-fail ": 'pi'" ": '${lib.getExe pi-coding-agent}'"
     substituteInPlace test/unit/pi-command.test.ts \
       --replace-fail "defaultPiCommand(), 'pi')" "defaultPiCommand(), '${lib.getExe pi-coding-agent}')"
-    # The version shown at session start
-    substituteInPlace src/acp/agent.ts \
-      --replace-fail "spawnSync('pi', ['--version']" "spawnSync('${lib.getExe pi-coding-agent}', ['--version']"
 
     # The tests write fake `pi` launchers with a `#!/usr/bin/env node` shebang; the build sandbox
     # has no /usr/bin/env.
@@ -43,6 +40,9 @@ buildNpmPackage (finalAttrs: {
   doCheck = true;
   checkPhase = ''
     runHook preCheck
+    # Look pi up on PATH as upstream does: the session tests empty PATH so `pi --version` fails
+    # fast, and running the real pi in each new session exceeds their 3 s timeout.
+    export PI_ACP_PI_COMMAND=pi
     npm test
     runHook postCheck
   '';
