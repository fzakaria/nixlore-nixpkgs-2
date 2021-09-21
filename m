From: "Robin Stumm" <dermetfan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] doc: rust: improve clarity of example snippet
Date: Tue, 21 Sep 2021 11:54:35 +0000
Message-ID: <138801.patch.84aee29ff62c@nixpkgs.nixlore.dev>
In-Reply-To: <138801@nixpkgs.nixlore.dev>
References: <138801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138801/commits/84aee29ff62cd3b4b74a500c22ae94f13379cf84
X-GitHub-Login: dermetfan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make it more clear that the return type is a string.

Co-authored-by: figsoda <figsoda@pm.me>
---
 doc/languages-frameworks/rust.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
index 09de57ff2bed..70d31f4eab42 100644
--- a/doc/languages-frameworks/rust.section.md
+++ b/doc/languages-frameworks/rust.section.md
@@ -142,7 +142,7 @@ rustPlatform.buildRustPackage rec {
   version = "1.0.0";
 
   cargoLock = let
-    fixupLockFile = path: /* ... */;
+    fixupLockFile = path: f (builtins.readFile path);
   in {
     lockFileContents = fixupLockFile ./Cargo.lock;
   };
