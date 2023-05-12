From: "Arjun Kathuria" <arjun.kathuria8@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update configuration-darwin.nix with streamly_0_8_3
Date: Fri, 12 May 2023 07:15:43 +0000
Message-ID: <231425.patch.a26b17ec1691@nixpkgs.nixlore.dev>
In-Reply-To: <231425@nixpkgs.nixlore.dev>
References: <231425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231425/commits/a26b17ec1691e7edb038888caa2943966ffa3fe0
X-GitHub-Login: arjunkathuria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Extends configuration-darwin.nix to add streamly_0_8_3 as having a `Cocoa` framework dependency, just like the normal `streamly` package
---
 pkgs/development/haskell-modules/configuration-darwin.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-darwin.nix b/pkgs/development/haskell-modules/configuration-darwin.nix
index 5ad58d156300..f1e32e8d56e7 100644
--- a/pkgs/development/haskell-modules/configuration-darwin.nix
+++ b/pkgs/development/haskell-modules/configuration-darwin.nix
@@ -35,6 +35,8 @@ self: super: ({
   double-conversion = addExtraLibrary pkgs.libcxx super.double-conversion;
 
   streamly = addBuildDepend darwin.apple_sdk.frameworks.Cocoa super.streamly;
+  
+  streamly_0_8_3 = addBuildDepend darwin.apple_sdk.frameworks.Cocoa super.streamly_0_8_3;
 
   apecs-physics = addPkgconfigDepends [
     darwin.apple_sdk.frameworks.ApplicationServices
