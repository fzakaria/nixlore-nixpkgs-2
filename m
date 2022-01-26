From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/thelounge: disable integrated package management when appropriate
Date: Wed, 26 Jan 2022 01:49:51 +0000
Message-ID: <156796.patch.b369221839c2@nixpkgs.nixlore.dev>
In-Reply-To: <156796@nixpkgs.nixlore.dev>
References: <156796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156796/commits/b369221839c22c17e6584609e2cb4cf60423ae86
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using The Lounge's NixOS module to manage packages, the packages are located in the Nix store.

Commands such as `thelounge install` need to write to the directory containing the packages. As such, these commands are disabled.
Additionally, The Lounge's method of checking for outdated packages involves calling Yarn, which requires a lockfile to exist in the packages directory. This module does not generate a lockfile, so this functionality is also disabled.
---
 .../modules/services/networking/thelounge.nix |  13 +-
 nixos/tests/thelounge.nix                     |   9 +-
 .../thelounge-packages-path.patch             | 119 +++++++++++++++++-
 3 files changed, 133 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/networking/thelounge.nix b/nixos/modules/services/networking/thelounge.nix
index ec23c8d7e96e..69bce71ad6a8 100644
--- a/nixos/modules/services/networking/thelounge.nix
+++ b/nixos/modules/services/networking/thelounge.nix
@@ -176,7 +176,18 @@ in
       };
     };
 
-    environment.systemPackages = [ pkgs.thelounge ];
+    environment.systemPackages =
+      let
+        thelounge =
+          if cfg.plugins != [ ] then
+            pkgs.runCommand "thelounge-wrapper"
+              {
+                buildInputs = [ pkgs.makeWrapper ];
+              }
+              "makeWrapper ${pkgs.thelounge}/bin/thelounge $out/bin/thelounge --prefix THELOUNGE_PACKAGES : ${plugins}"
+          else pkgs.thelounge;
+      in
+      [ thelounge ];
   };
 
   meta = {
diff --git a/nixos/tests/thelounge.nix b/nixos/tests/thelounge.nix
index 26d15cde7a40..06139695a89c 100644
--- a/nixos/tests/thelounge.nix
+++ b/nixos/tests/thelounge.nix
@@ -54,10 +54,14 @@ import ./make-test-python.nix {
                                               assert any([theme["name"] == "thelounge-theme-solarized" for theme in payload["themes"]])
                                             ''}
 
-                                            break
+                                            await ws.send_str("42" + json.dumps(["changelog"]))
                                         elif event == "auth:start":
                                             payload = ["auth:perform", {"user": user, "password": password}]
                                             await ws.send_str("42" + json.dumps(payload))
+                                        elif event == "changelog":
+                                            assert payload["packages"] is False
+
+                                            break
 
 
             asyncio.run(main())
@@ -116,5 +120,8 @@ import ./make-test-python.nix {
     public.succeed("PYTHONUNBUFFERED=1 test-runner")
     private.succeed("PYTHONUNBUFFERED=1 test-runner john password123")
     private.succeed("PYTHONUNBUFFERED=1 test-runner jane password123")
+
+    for command in ["install foo", "uninstall foo", "outdated", "upgrade"]:
+        private.succeed(f"sudo -u thelounge thelounge {command} |& grep NixOS")
   '';
 }
diff --git a/pkgs/development/node-packages/thelounge-packages-path.patch b/pkgs/development/node-packages/thelounge-packages-path.patch
index c0a9ad80be2f..e820c6f86149 100644
--- a/pkgs/development/node-packages/thelounge-packages-path.patch
+++ b/pkgs/development/node-packages/thelounge-packages-path.patch
@@ -1,15 +1,122 @@
+diff --git a/src/command-line/install.js b/src/command-line/install.js
+index bc30a851..e35664b5 100644
+--- a/src/command-line/install.js
++++ b/src/command-line/install.js
+@@ -17,6 +17,11 @@ program
+ 		const path = require("path");
+ 		const packageJson = require("package-json");
+ 
++		if (Helper.isUsingNixOSPackages()) {
++			log.error("This command is disabled because packages are being managed via the NixOS module.");
++			return;
++		}
++
+ 		if (!fs.existsSync(Helper.getConfigPath())) {
+ 			log.error(`${Helper.getConfigPath()} does not exist.`);
+ 			return;
+diff --git a/src/command-line/outdated.js b/src/command-line/outdated.js
+index 72c561d4..19455b0e 100644
+--- a/src/command-line/outdated.js
++++ b/src/command-line/outdated.js
+@@ -10,6 +10,11 @@ program
+ 	.description("Check for any outdated packages")
+ 	.on("--help", Utils.extraHelp)
+ 	.action(async () => {
++		if (process.env.THELOUNGE_PACKAGES !== undefined) {
++			log.error("This command is disabled because packages are being managed via the NixOS module.");
++			return;
++		}
++
+ 		log.info("Checking for outdated packages");
+ 
+ 		await packageManager
+diff --git a/src/command-line/uninstall.js b/src/command-line/uninstall.js
+index 8686e668..d4fbbb97 100644
+--- a/src/command-line/uninstall.js
++++ b/src/command-line/uninstall.js
+@@ -14,6 +14,11 @@ program
+ 		const fs = require("fs");
+ 		const path = require("path");
+ 
++		if (Helper.isUsingNixOSPackages()) {
++			log.error("This command is disabled because packages are being managed via the NixOS module.");
++			return;
++		}
++
+ 		const packagesConfig = path.join(Helper.getPackagesPath(), "package.json");
+ 		const packages = JSON.parse(fs.readFileSync(packagesConfig, "utf-8"));
+ 
+diff --git a/src/command-line/upgrade.js b/src/command-line/upgrade.js
+index 6911ad72..b22a8374 100644
+--- a/src/command-line/upgrade.js
++++ b/src/command-line/upgrade.js
+@@ -14,6 +14,11 @@ program
+ 		const fs = require("fs");
+ 		const path = require("path");
+ 
++		if (Helper.isUsingNixOSPackages()) {
++			log.error("This command is disabled because packages are being managed via the NixOS module.");
++			return;
++		}
++
+ 		// Get paths to the location of packages directory
+ 		const packagesConfig = path.join(Helper.getPackagesPath(), "package.json");
+ 		const packagesList = JSON.parse(fs.readFileSync(packagesConfig, "utf-8")).dependencies;
 diff --git a/src/helper.js b/src/helper.js
-index 27352b53..7078e4c5 100644
+index 27352b53..c50fa092 100644
 --- a/src/helper.js
 +++ b/src/helper.js
-@@ -110,6 +110,10 @@ function setHome(newPath) {
+@@ -19,6 +19,7 @@ let packagesPath;
+ let fileUploadPath;
+ let userLogsPath;
+ let clientCertificatesPath;
++let usingNixOSPackages;
+ 
+ const Helper = {
+ 	config: null,
+@@ -44,6 +45,7 @@ const Helper = {
+ 	parseHostmask,
+ 	compareHostmask,
+ 	compareWithWildcard,
++	isUsingNixOSPackages,
+ 
+ 	password: {
+ 		hash: passwordHash,
+@@ -109,6 +111,11 @@ function setHome(newPath) {
+ 	packagesPath = path.join(homePath, "packages");
  	userLogsPath = path.join(homePath, "logs");
  	clientCertificatesPath = path.join(homePath, "certificates");
- 
-+	if (process.env.THELOUNGE_PACKAGES !== undefined) {
++	usingNixOSPackages = process.env.THELOUNGE_PACKAGES !== undefined;
++
++	if (usingNixOSPackages) {
 +		packagesPath = process.env.THELOUNGE_PACKAGES;
 +	}
-+
+ 
  	// Reload config from new home location
  	if (fs.existsSync(configPath)) {
- 		const userConfig = require(configPath);
+@@ -200,6 +207,10 @@ function getPackageModulePath(packageName) {
+ 	return path.join(Helper.getPackagesPath(), "node_modules", packageName);
+ }
+ 
++function isUsingNixOSPackages() {
++	return usingNixOSPackages;
++}
++
+ function ip2hex(address) {
+ 	// no ipv6 support
+ 	if (!net.isIPv4(address)) {
+diff --git a/src/plugins/packages/index.js b/src/plugins/packages/index.js
+index 6db96280..c8863f2b 100644
+--- a/src/plugins/packages/index.js
++++ b/src/plugins/packages/index.js
+@@ -186,6 +186,10 @@ function watchPackages(packageJson) {
+ }
+ 
+ async function outdated(cacheTimeout = TIME_TO_LIVE) {
++	if (Helper.isUsingNixOSPackages()) {
++		return false;
++	}
++
+ 	if (cache.outdated !== undefined) {
+ 		return cache.outdated;
+ 	}
