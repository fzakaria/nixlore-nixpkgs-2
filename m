From: "af280cf94190a54043e947948a0031ce7ed71dc" <o@catgir.ls>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fix(update/v8): get v8 version from deno_core
Date: Thu, 21 Sep 2023 14:58:49 +0000
Message-ID: <256509.patch.ef1f137bae5b@nixpkgs.nixlore.dev>
In-Reply-To: <256509@nixpkgs.nixlore.dev>
References: <256509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256509/commits/ef1f137bae5b13bd7b9b12e8d56f31f27e0d5b01
X-GitHub-Login: af280cf94190a54043e947948a0031ce7ed71dc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/deno/update/librusty_v8.ts | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/web/deno/update/librusty_v8.ts b/pkgs/development/web/deno/update/librusty_v8.ts
index d9d57d2908db..e9e5fb440552 100644
--- a/pkgs/development/web/deno/update/librusty_v8.ts
+++ b/pkgs/development/web/deno/update/librusty_v8.ts
@@ -18,6 +18,15 @@ interface PrefetchResult {
   sha256: string;
 }
 
+const getDenoCoreVersion = async (
+  owner: string,
+  repo: string,
+  version: string
+) =>
+  fetch(`https://github.com/${owner}/${repo}/raw/${version}/Cargo.toml`)
+    .then((res) => res.text())
+    .then((txt) => toml.parse(txt).workspace.dependencies.deno_core.version
+
 const getLibrustyV8Version = async (
   owner: string,
   repo: string,
@@ -74,7 +83,8 @@ export async function updateLibrustyV8(
 ) {
   log("Starting librusty_v8 update");
   // 0.0.0
-  const version = await getLibrustyV8Version(owner, repo, denoVersion);
+  const denoCoreVersion = await getDenoCoreVersion(owner, repo, denoVersion);
+  const version = await getLibrustyV8Version(owner, "deno_core", denoCoreVersion);
   if (typeof version !== "string") {
     throw "no librusty_v8 version";
   }
