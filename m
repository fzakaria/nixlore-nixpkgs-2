From: "Dan Buch" <dan@meatballhat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fetch-yarn-deps: warn on undefined expected hash
Date: Wed, 13 Sep 2023 19:16:02 +0000
Message-ID: <255009.patch.14f76a96e8c2@nixpkgs.nixlore.dev>
In-Reply-To: <255009@nixpkgs.nixlore.dev>
References: <255009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255009/commits/14f76a96e8c25caa9f1cd278f4799e4ad37e2bb4
X-GitHub-Login: meatballhat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

instead of rejecting, given that the expected hash may not be known/provided.
---
 pkgs/build-support/node/fetch-yarn-deps/index.js | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/node/fetch-yarn-deps/index.js b/pkgs/build-support/node/fetch-yarn-deps/index.js
index 04f47362b10d..de2a09ee9041 100755
--- a/pkgs/build-support/node/fetch-yarn-deps/index.js
+++ b/pkgs/build-support/node/fetch-yarn-deps/index.js
@@ -37,7 +37,9 @@ const downloadFileHttps = (fileName, url, expectedHash, hashType = 'sha1') => {
 			res.on('end', () => {
 				file.close()
 				const h = hash.read()
-				if (h != expectedHash) return reject(new Error(`hash mismatch, expected ${expectedHash}, got ${h}`))
+				if (expectedHash === undefined){
+					console.log(`Warning: lockfile url ${url} doesn't end in "#<hash>" to validate against. Downloaded file had hash ${h}.`);
+				} else if (h != expectedHash) return reject(new Error(`hash mismatch, expected ${expectedHash}, got ${h}`))
 				resolve()
 			})
                         res.on('error', e => reject(e))
