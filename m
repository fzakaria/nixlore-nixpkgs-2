From: "O_O" <122770437+zvxzvxzv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix(deno/update): fetch V8 version from deno_core
Date: Fri, 22 Sep 2023 20:11:35 +0000
Message-ID: <256753.patch.87bfb204dadc@nixpkgs.nixlore.dev>
In-Reply-To: <256753@nixpkgs.nixlore.dev>
References: <256753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256753/commits/87bfb204dadc9f288e3a7b179c722d727b1fb508
X-GitHub-Login: hiheyhello123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/deno/update/librusty_v8.ts | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/web/deno/update/librusty_v8.ts b/pkgs/development/web/deno/update/librusty_v8.ts
index b593a4cf1056..1b6e419182ae 100644
--- a/pkgs/development/web/deno/update/librusty_v8.ts
+++ b/pkgs/development/web/deno/update/librusty_v8.ts
@@ -19,14 +19,14 @@ interface PrefetchResult {
 }
 
 const getDependencyVersion = async ( 
-   owner: string, 
-   repo: string, 
-   version: string, 
-   dependency: string
- ) => 
-   fetch(`https://github.com/${owner}/${repo}/raw/${version}/Cargo.toml`) 
-     .then((res) => res.text()) 
-     .then((txt) => toml.parse(txt).workspace.dependencies[dependency].version);
+  owner: string, 
+  repo: string, 
+  version: string, 
+  dependency: string
+) => 
+  fetch(`https://github.com/${owner}/${repo}/raw/${version}/Cargo.toml`) 
+    .then((res) => res.text()) 
+    .then((txt) => toml.parse(txt).workspace.dependencies[dependency].version);
 
 const fetchArchShaTasks = (version: string, arches: Architecture[]) =>
   arches.map(
