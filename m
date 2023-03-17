From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] maintainers/scripts/convert-to-import-cargo-lock: don't add duplicate outputHashes
Date: Fri, 17 Mar 2023 19:23:40 +0000
Message-ID: <221716.patch.34c848fe08c4@nixpkgs.nixlore.dev>
In-Reply-To: <221716@nixpkgs.nixlore.dev>
References: <221716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221716/commits/34c848fe08c45e475a1c310401a29d37efd46a74
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/convert-to-import-cargo-lock/src/main.rs | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/maintainers/scripts/convert-to-import-cargo-lock/src/main.rs b/maintainers/scripts/convert-to-import-cargo-lock/src/main.rs
index 3b9bef83e683..86bfc1a0d6bd 100644
--- a/maintainers/scripts/convert-to-import-cargo-lock/src/main.rs
+++ b/maintainers/scripts/convert-to-import-cargo-lock/src/main.rs
@@ -114,11 +114,6 @@ fn convert(attr: &str, hashes: &mut HashMap<String, String>) -> anyhow::Result<(
             .expect("dependency should have well-formed source url");
 
         if let Some(hash) = hashes.get(original_url) {
-            git_dependencies.push((
-                format!("{}-{}", package.name, package.version),
-                hash.clone(),
-            ));
-
             continue;
         }
 
