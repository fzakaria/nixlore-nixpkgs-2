From: "af280cf94190a54043e947948a0031ce7ed71dc" <o@catgir.ls>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] reduce repetitive code
Date: Thu, 21 Sep 2023 14:58:50 +0000
Message-ID: <256509.patch.7975b421bc7e@nixpkgs.nixlore.dev>
In-Reply-To: <256509@nixpkgs.nixlore.dev>
References: <256509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256509/commits/7975b421bc7e0c629970159e3bf054cd711c3faa
X-GitHub-Login: af280cf94190a54043e947948a0031ce7ed71dc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/web/deno/update/librusty_v8.ts | 18 +++++-------------
 1 file changed, 5 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/web/deno/update/librusty_v8.ts b/pkgs/development/web/deno/update/librusty_v8.ts
index e9e5fb440552..ce616a14abf6 100644
--- a/pkgs/development/web/deno/update/librusty_v8.ts
+++ b/pkgs/development/web/deno/update/librusty_v8.ts
@@ -18,23 +18,15 @@ interface PrefetchResult {
   sha256: string;
 }
 
-const getDenoCoreVersion = async (
-  owner: string,
-  repo: string,
-  version: string
-) =>
-  fetch(`https://github.com/${owner}/${repo}/raw/${version}/Cargo.toml`)
-    .then((res) => res.text())
-    .then((txt) => toml.parse(txt).workspace.dependencies.deno_core.version
-
-const getLibrustyV8Version = async (
+const getDependencyVersion = async (
   owner: string,
   repo: string,
   version: string,
+  dependency: string,
 ) =>
   fetch(`https://github.com/${owner}/${repo}/raw/${version}/Cargo.toml`)
     .then((res) => res.text())
-    .then((txt) => toml.parse(txt).workspace.dependencies.v8.version);
+    .then((txt) => toml.parse(txt).workspace.dependencies[dependency].version;
 
 const fetchArchShaTasks = (version: string, arches: Architecture[]) =>
   arches.map(
@@ -83,8 +75,8 @@ export async function updateLibrustyV8(
 ) {
   log("Starting librusty_v8 update");
   // 0.0.0
-  const denoCoreVersion = await getDenoCoreVersion(owner, repo, denoVersion);
-  const version = await getLibrustyV8Version(owner, "deno_core", denoCoreVersion);
+  const denoCoreVersion = await getDependencyVersion(owner, repo, denoVersion, "deno_core");
+  const version = await getDependencyVersion(owner, "deno_core", denoCoreVersion, "v8");
   if (typeof version !== "string") {
     throw "no librusty_v8 version";
   }
