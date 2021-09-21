From: "Robin Stumm" <serverkorken@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] doc: rust: rephrase paragraph about `cargoLock.lockFileContents`
Date: Tue, 21 Sep 2021 11:54:37 +0000
Message-ID: <138801.patch.02e3cd013038@nixpkgs.nixlore.dev>
In-Reply-To: <138801@nixpkgs.nixlore.dev>
References: <138801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138801/commits/02e3cd0130385ecf0aa36a7ce341623754e87cb3
X-GitHub-Login: dermetfan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mentioning that `Cargo.lock` cannot be patched in the `patchPhase`
---
 doc/languages-frameworks/rust.section.md | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
index cb14a7726e42..b2f045b11b32 100644
--- a/doc/languages-frameworks/rust.section.md
+++ b/doc/languages-frameworks/rust.section.md
@@ -131,10 +131,10 @@ rustPlatform.buildRustPackage {
 This will retrieve the dependencies using fixed-output derivations from
 the specified lockfile.
 
-Alternatively, `cargoLock.lockFileContents` can be set to a string of
-the contents of a `Cargo.lock` file, for example if you need to
-preprocess or generate the file as part of your build:
-
+One caveat is that `Cargo.lock` cannot be patched in the `patchPhase`
+because it runs after the dependencies have already been fetched. If
+you need to patch or generate the lockfile you can alternatively set
+`cargoLock.lockFileContents` to a string of its contents:
 
 ```nix
 rustPlatform.buildRustPackage {
