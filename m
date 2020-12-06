From: "Marin" <supermarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] [rage] Fix macOS build
Date: Sun, 06 Dec 2020 11:22:36 +0000
Message-ID: <106051.patch.ecd3e649c5e5@nixpkgs.nixlore.dev>
In-Reply-To: <106051@nixpkgs.nixlore.dev>
References: <106051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106051/commits/ecd3e649c5e57b6c8dc2788377811805aeb185c4
X-GitHub-Login: supermarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the explicit Foundation dep, linker fails with this message:
```
  = note: ld: framework not found Foundation
          clang-7: error: linker command failed with exit code 1 (use -v to see invocation)


error: aborting due to previous error

error: could not compile `i18n-embed-fl`
```
---
 pkgs/tools/security/rage/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/security/rage/default.nix b/pkgs/tools/security/rage/default.nix
index 1e0164e10cf4..22fc3b116ee8 100644
--- a/pkgs/tools/security/rage/default.nix
+++ b/pkgs/tools/security/rage/default.nix
@@ -15,7 +15,10 @@ rustPlatform.buildRustPackage rec {
 
   nativeBuildInputs = [ installShellFiles ];
 
-  buildInputs = stdenv.lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.Security ];
+  buildInputs = stdenv.lib.optionals stdenv.isDarwin [
+    darwin.apple_sdk.frameworks.Security
+    darwin.apple_sdk.frameworks.Foundation
+  ];
 
   postBuild = ''
     cargo run --example generate-docs
