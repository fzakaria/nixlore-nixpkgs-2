From: "Mark Vainomaa" <mikroskeem@mikroskeem.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deno: fix sharedLibrary value usage
Date: Sat, 18 Dec 2021 13:12:44 +0000
Message-ID: <151185.patch.f8fa489193b5@nixpkgs.nixlore.dev>
In-Reply-To: <151185@nixpkgs.nixlore.dev>
References: <151185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151185/commits/f8fa489193b5a1df728c2bb22b833b4e8b14b2b5
X-GitHub-Login: mikroskeem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

stdenv.hostPlatform.extensions.sharedLibrary value always contains a
dot, which means find command was trying to match
libswc_common..(so|dylib)
---
 pkgs/development/web/deno/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/web/deno/default.nix b/pkgs/development/web/deno/default.nix
index 5ed93c85ff0e..0c4f2a353725 100644
--- a/pkgs/development/web/deno/default.nix
+++ b/pkgs/development/web/deno/default.nix
@@ -44,7 +44,7 @@ rustPlatform.buildRustPackage rec {
   doCheck = false;
 
   preInstall = ''
-    find ./target -name libswc_common.${stdenv.hostPlatform.extensions.sharedLibrary} -delete
+    find ./target -name libswc_common${stdenv.hostPlatform.extensions.sharedLibrary} -delete
   '';
 
   postInstall = ''
