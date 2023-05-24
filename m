From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] buildGoModule: remove unused `with builtins;`
Date: Wed, 24 May 2023 15:56:44 +0000
Message-ID: <233845.patch.abd5dfa01396@nixpkgs.nixlore.dev>
In-Reply-To: <233845@nixpkgs.nixlore.dev>
References: <233845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233845/commits/abd5dfa01396942cf65cea34829e448ed4263950
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/go/module.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
index 2c5d1827cdea..f1f25a92da30 100644
--- a/pkgs/build-support/go/module.nix
+++ b/pkgs/build-support/go/module.nix
@@ -55,8 +55,6 @@
 
 , ... }@args':
 
-with builtins;
-
 assert goPackagePath != "" -> throw "`goPackagePath` is not needed with `buildGoModule`";
 assert (vendorSha256 == "_unset" && vendorHash == "_unset") -> throw "either `vendorHash` or `vendorSha256` is required";
 assert (vendorSha256 != "_unset" && vendorHash != "_unset") -> throw "both `vendorHash` and `vendorSha256` set. only one can be set.";
