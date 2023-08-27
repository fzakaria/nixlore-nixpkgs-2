From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib: add fakeSri256 and fakeSri512
Date: Sun, 27 Aug 2023 14:44:14 +0000
Message-ID: <251785.patch.3c4f5e4b0530@nixpkgs.nixlore.dev>
In-Reply-To: <251785@nixpkgs.nixlore.dev>
References: <251785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251785/commits/3c4f5e4b0530f5b2a2e638f4f27742441ebd75da
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because they can be useful for updater scripts.
---
 lib/default.nix    | 2 +-
 lib/deprecated.nix | 2 ++
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/lib/default.nix b/lib/default.nix
index 136f4a4a4637c..14822a33630e2 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -158,7 +158,7 @@ let
       mergeAttrsWithFunc mergeAttrsConcatenateValues
       mergeAttrsNoOverride mergeAttrByFunc mergeAttrsByFuncDefaults
       mergeAttrsByFuncDefaultsClean mergeAttrBy
-      fakeHash fakeSha256 fakeSha512
+      fakeHash fakeSha256 fakeSha512 fakeSri256 fakeSri512
       nixType imap;
     inherit (self.versions)
       splitVersion;
diff --git a/lib/deprecated.nix b/lib/deprecated.nix
index ed14e04bbd68d..b551fbfd3516f 100644
--- a/lib/deprecated.nix
+++ b/lib/deprecated.nix
@@ -304,4 +304,6 @@ rec {
   fakeHash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   fakeSha256 = "0000000000000000000000000000000000000000000000000000000000000000";
   fakeSha512 = "00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000";
+  fakeSri256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
+  fakeSri512 = "sha512-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA==";
 }
