From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sequoia: fix build by providing correct libclang output
Date: Mon, 17 May 2021 23:56:30 +0000
Message-ID: <123424.patch.885ad4d71523@nixpkgs.nixlore.dev>
In-Reply-To: <123424@nixpkgs.nixlore.dev>
References: <123424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123424/commits/885ad4d71523b7472a4ed3a4ee21529fba1f9e7c
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

broken by the big llvmPackages output split
---
 pkgs/tools/security/sequoia/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/sequoia/default.nix b/pkgs/tools/security/sequoia/default.nix
index 35fc6e278b82..bc9a94fa5fdb 100644
--- a/pkgs/tools/security/sequoia/default.nix
+++ b/pkgs/tools/security/sequoia/default.nix
@@ -41,7 +41,7 @@ rustPlatform.buildRustPackage rec {
     cargo
     rustc
     git
-    llvmPackages_10.libclang
+    llvmPackages_10.libclang.lib
     llvmPackages_10.clang
     ensureNewerSourcesForZipFilesHook
     capnproto
