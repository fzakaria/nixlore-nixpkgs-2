From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] maintainers/scripts/convert-to-import-cargo-lock: fetch submodules
Date: Fri, 17 Mar 2023 19:23:41 +0000
Message-ID: <221716.patch.f4f4c8bca28b@nixpkgs.nixlore.dev>
In-Reply-To: <221716@nixpkgs.nixlore.dev>
References: <221716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221716/commits/f4f4c8bca28b2449c0343b8d1caf31b98cad3b30
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/convert-to-import-cargo-lock/src/main.rs | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/maintainers/scripts/convert-to-import-cargo-lock/src/main.rs b/maintainers/scripts/convert-to-import-cargo-lock/src/main.rs
index 86bfc1a0d6bd..6eb6768d14e9 100644
--- a/maintainers/scripts/convert-to-import-cargo-lock/src/main.rs
+++ b/maintainers/scripts/convert-to-import-cargo-lock/src/main.rs
@@ -133,7 +133,7 @@ fn convert(attr: &str, hashes: &mut HashMap<String, String>) -> anyhow::Result<(
 
         let prefetch_output: PrefetchOutput = serde_json::from_slice(
             &Command::new("nix-prefetch-git")
-                .args(["--url", url, "--rev", rev, "--quiet"])
+                .args(["--url", url, "--rev", rev, "--quiet", "--fetch-submodules"])
                 .output()?
                 .stdout,
         )?;
