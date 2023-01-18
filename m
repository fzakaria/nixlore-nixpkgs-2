From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustPlatform.importCargoLock: pass allRefs to builtins.fetchGit
Date: Wed, 18 Jan 2023 00:02:35 +0000
Message-ID: <211298.patch.2be877b7912d@nixpkgs.nixlore.dev>
In-Reply-To: <211298@nixpkgs.nixlore.dev>
References: <211298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211298/commits/2be877b7912d65961986e99359d9313b9e6a57da
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/import-cargo-lock.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/rust/import-cargo-lock.nix b/pkgs/build-support/rust/import-cargo-lock.nix
index 7a4ddec3ebd1..42e448b8246f 100644
--- a/pkgs/build-support/rust/import-cargo-lock.nix
+++ b/pkgs/build-support/rust/import-cargo-lock.nix
@@ -131,6 +131,7 @@ let
             builtins.fetchGit {
               inherit (gitParts) url;
               rev = gitParts.sha;
+              allRefs = true;
             }
           else
             missingHash;
