From: "O_O" <122770437+zvxzvxzv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fix(deno/update): fetch V8 version from deno_core
Date: Fri, 22 Sep 2023 20:11:34 +0000
Message-ID: <256753.patch.b94f555142c0@nixpkgs.nixlore.dev>
In-Reply-To: <256753@nixpkgs.nixlore.dev>
References: <256753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256753/commits/b94f555142c02bc4782d0b86837b47ea231ed0cd
X-GitHub-Login: hiheyhello123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../web/deno/update/librusty_v8.ts            | 20 ++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/web/deno/update/librusty_v8.ts b/pkgs/development/web/deno/update/librusty_v8.ts
index d9d57d2908db..b593a4cf1056 100644
--- a/pkgs/development/web/deno/update/librusty_v8.ts
+++ b/pkgs/development/web/deno/update/librusty_v8.ts
@@ -18,14 +18,15 @@ interface PrefetchResult {
   sha256: string;
 }
 
-const getLibrustyV8Version = async (
-  owner: string,
-  repo: string,
-  version: string,
-) =>
-  fetch(`https://github.com/${owner}/${repo}/raw/${version}/Cargo.toml`)
-    .then((res) => res.text())
-    .then((txt) => toml.parse(txt).workspace.dependencies.v8.version);
+const getDependencyVersion = async ( 
+   owner: string, 
+   repo: string, 
+   version: string, 
+   dependency: string
+ ) => 
+   fetch(`https://github.com/${owner}/${repo}/raw/${version}/Cargo.toml`) 
+     .then((res) => res.text()) 
+     .then((txt) => toml.parse(txt).workspace.dependencies[dependency].version);
 
 const fetchArchShaTasks = (version: string, arches: Architecture[]) =>
   arches.map(
@@ -74,7 +75,8 @@ export async function updateLibrustyV8(
 ) {
   log("Starting librusty_v8 update");
   // 0.0.0
-  const version = await getLibrustyV8Version(owner, repo, denoVersion);
+  const denoCoreVersion = await getDependencyVersion(owner, repo, denoVersion, "deno_core");
+  const version = await getDependencyVersion(owner, "deno_core", denoCoreVersion, "v8");
   if (typeof version !== "string") {
     throw "no librusty_v8 version";
   }
