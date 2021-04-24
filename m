From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] WIP yarn
Date: Sat, 24 Apr 2021 21:26:47 +0000
Message-ID: <120566.patch.7c30393667f9@nixpkgs.nixlore.dev>
In-Reply-To: <120566@nixpkgs.nixlore.dev>
References: <120566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120566/commits/7c30393667f963309d2b1d408ee5b03933ef0004
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node/fetch-yarn-deps/index.js             | 63 +++++++++++++++----
 .../yarn2nix/lib/urlToName.js                 | 10 ++-
 pkgs/servers/chatwoot/default.nix             | 23 +++----
 3 files changed, 71 insertions(+), 25 deletions(-)

diff --git a/pkgs/build-support/node/fetch-yarn-deps/index.js b/pkgs/build-support/node/fetch-yarn-deps/index.js
index e728ad89e1c4..678aca2ea2b2 100755
--- a/pkgs/build-support/node/fetch-yarn-deps/index.js
+++ b/pkgs/build-support/node/fetch-yarn-deps/index.js
@@ -23,7 +23,7 @@ const exec = async (...args) => {
 const urlToName = url => {
   const isCodeloadGitTarballUrl = url.startsWith('https://codeload.github.com/') && url.includes('/tar.gz/')
 
-  if (url.startsWith('git+') || isCodeloadGitTarballUrl) {
+  if (url.startsWith('git+') /*|| yarnExotics[new URL(url).pathname]*/ || isCodeloadGitTarballUrl) {
     return path.basename(url)
   } else {
     return url
@@ -36,13 +36,13 @@ const downloadFileHttps = (fileName, url, expectedHash) => {
 	return new Promise((resolve, reject) => {
 		https.get(url, (res) => {
 			const file = fs.createWriteStream(fileName)
-			const hash = crypto.createHash('sha1')
+			const hash = crypto.createHash(expectedHash.type)
 			res.pipe(file)
 			res.pipe(hash).setEncoding('hex')
 			res.on('end', () => {
 				file.close()
 				const h = hash.read()
-				if (h != expectedHash) return reject(new Error(`hash mismatch, expected ${expectedHash}, got ${h}`))
+				if (h != expectedHash.string) return reject(new Error(`[${url}]: hash mismatch, expected ${expectedHash.string}, got ${h}`))
 				resolve()
 			})
                         res.on('error', e => reject(e))
@@ -72,20 +72,57 @@ const downloadGit = async (fileName, url, rev) => {
 	await exec('rm', [ '-rf', fileName + '.tmp', ])
 }
 
+
+// yarn automatically detects https urls pointing to git repos and converts them into their respective git url
+// this reproduces this behaviour
+// yarn's code: https://github.com/yarnpkg/yarn/tree/master/src/resolvers/exotics
+const genericGit = ({ url, fileName, rev }) => {
+	return downloadGit(fileName, url, rev)		
+}
+
+// TODO: maybe turn this into an impl that can be reused by both fixup_yarn_lock and fetch-yarn-deps by adding a .getFilename() method and making it importable from both
+const yarnExotics = {
+	'codeload.github.com': ({ url, fileName, hash }) => {
+		// https://codeload.github.com/hirak/prestissimo/zip/refs/heads/master
+		const [user, repo, type, , , rev] = exploded.pathExploded
+		return downloadGit(fileName, `https://github.com/${user}/${repo}.git`, rev)
+	},
+	'github.com': genericGit,
+	'bitbucket.org': genericGit,
+	'gist.github.com': (args) => {
+		return genericGit({ ...args, url: `https://gist.github.com/${args.exploded.pathExploded[0]}` })
+	},
+	'gitlab.com': genericGit,
+}
+
 const downloadPkg = (pkg, verbose) => {
-	const [ url, hash ] = pkg.resolved.split('#')
+	const [ url, rev ] = pkg.resolved.split('#') // rev might be null
+	const integrity = pkg.integrity
+
+	let hash
+	if (integrity) { // this is the stronger hash so we should use that, rev is just sha1
+	  let [ type, hash64 ] = integrity.split('-')
+	  hash = { type, string: Buffer.from(hash64, 'base64').toString('hex') }
+	} else {
+	  hash = { type: 'sha1', string: rev }
+	}
+
+	const exploded = new URL(url)
+	exploded.pathExploded = exploded.pathname.split('/').slice(1)
+
 	if (verbose) console.log('downloading ' + url)
+
 	const fileName = urlToName(url)
-	if (url.startsWith('https://codeload.github.com/') && url.includes('/tar.gz/')) {
-		const s = url.split('/')
-		downloadGit(fileName, `https://github.com/${s[3]}/${s[4]}.git`, s[6])
-	} else if (url.startsWith('https://')) {
+
+	/*if (yarnExotics[exploded.hostname]) {
+		return yarnExotics[exploded.hostname]({ url, fileName, hash, exploded, rev })
+	} else*/ if (url.startsWith('https://')) {
 		return downloadFileHttps(fileName, url, hash)
-	} else if (url.startsWith('git:')) {
-		return downloadGit(fileName, url.replace(/^git\+/, ''), hash)
-	} else if (url.startsWith('git+')) {
-		return downloadGit(fileName, url.replace(/^git\+/, ''), hash)
-	} else if (url.startsWith('file:')) {
+	} else if (exploded.protocol === 'git:') {
+		return downloadGit(fileName, url.replace(/^git\+/, ''), rev)
+	} else if (exploded.protocol.startsWith('git+')) {
+		return downloadGit(fileName, url.replace(/^git\+/, ''), rev)
+	} else if (exploded.protocol === 'file:') {
 		console.warn(`ignoring unsupported file:path url "${url}"`)
 	} else {
 		throw new Error('don\'t know how to download "' + url + '"')
diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/urlToName.js b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/urlToName.js
index d3c7288a50a4..67279ed4cc70 100644
--- a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/urlToName.js
+++ b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/urlToName.js
@@ -9,6 +9,14 @@ const path = require('path')
 // - git+https://1234user:1234pass@git.graphile.com/git/users/1234user/postgraphile-supporter.git
 // - https://codeload.github.com/Gargron/emoji-mart/tar.gz/934f314fd8322276765066e8a2a6be5bac61b1cf
 
+const yarnExotics = [
+  'codeload.github.com',
+  'github.com',
+  'bitbucket.org',
+  'gist.github.com',
+  'gitlab.com'
+]
+
 function urlToName(url) {
 
   // Yarn generates `codeload.github.com` tarball URLs, where the final
@@ -17,7 +25,7 @@ function urlToName(url) {
   let isCodeloadGitTarballUrl =
     url.startsWith('https://codeload.github.com/') && url.includes('/tar.gz/')
 
-  if (url.startsWith('git+') || isCodeloadGitTarballUrl) {
+  if (url.startsWith('git+') /*|| yarnExotics.indexOf(new URL(url).hostname)*/ !== -1 || isCodeloadGitTarballUrl) {
     return path.basename(url)
   }
 
diff --git a/pkgs/servers/chatwoot/default.nix b/pkgs/servers/chatwoot/default.nix
index a2651fd29fcf..1c1a06553abd 100644
--- a/pkgs/servers/chatwoot/default.nix
+++ b/pkgs/servers/chatwoot/default.nix
@@ -1,8 +1,5 @@
 { lib
 , stdenv
-#, bundlerApp
-#, bundlerUpdateScript
-#, ruby
 , bundlerEnv
 , fetchFromGitHub
 , rubyPackages_3_0
@@ -14,6 +11,8 @@
 , fixup_yarn_lock
 , git
 , cacert
+, which
+, strace
 }:
 
 with rubyPackages_3_0;
@@ -72,16 +71,16 @@ stdenv.mkDerivation rec {
     };
   };
 
-  /* yarnOfflineCache = fetchYarnDeps {
+  yarnOfflineCache = fetchYarnDeps {
     yarnLock = src + "/yarn.lock";
-    sha256 = lib.fakeSha256;
+    sha256 = "19ihzd5zkml5ii660cbqprd7iyjrhczxb01pz5swx6ign9zsd18x";
   };
 
   assets = stdenv.mkDerivation {
     pname = "chatwoot-assets";
     inherit version src;
 
-    nativeBuildInputs = [ rubyEnv.wrappedRuby rubyEnv.bundler nodejs-16_x yarn git cacert ];
+    nativeBuildInputs = [ rubyEnv.wrappedRuby rubyEnv.bundler nodejs-16_x yarn git cacert which strace ];
 
     # Since version 12.6.0, the rake tasks need the location of git,
     # so we have to apply the location patches here too.
@@ -98,8 +97,7 @@ stdenv.mkDerivation rec {
       # rm lib/tasks/yarn.rake
 
       # The rake tasks won't run without a basic configuration in place
-      # mv config/database.yml.env config/database.yml
-      # mv config/gitlab.yml.example config/gitlab.yml
+      cp .env.example .env
 
       # Yarn and bundler wants a real home directory to write cache, config, etc to
       export HOME=$NIX_BUILD_TOP/fake_home
@@ -109,8 +107,11 @@ stdenv.mkDerivation rec {
 
       # Fixup "resolved"-entries in yarn.lock to match our offline cache
       ${fixup_yarn_lock}/bin/fixup_yarn_lock yarn.lock
+      cat yarn.lock | grep is-plain-object
 
-      yarn install --offline --frozen-lockfile --ignore-scripts --no-progress --non-interactive
+      # TODO: it "can't find git" which appears to be PWD being missing https://fantashit.com/error-couldn-t-find-the-binary-git/
+      # yarn install --verbose --offline --frozen-lockfile --ignore-scripts --no-progress --non-interactive
+      npm i --verbose
 
       patchShebangs node_modules/
 
@@ -132,7 +133,7 @@ stdenv.mkDerivation rec {
 
       runHook postInstall
     '';
-  }; */
+  };
 
   src = fetchFromGitHub {
     owner = "mkg20001";
@@ -192,7 +193,7 @@ stdenv.mkDerivation rec {
       ln -s "$TARGET" "$LOCAL"
     }
     cp -r . $out
-    # ln -sf ''${assets} $out/public/assets
+    ln -sf ${assets} $out/public/assets
     # rm -rf $out/log
     lnk log /var/log/chatwoot
     lnk tmp /tmp
