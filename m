From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ligo: fix build on darwin
Date: Fri, 05 May 2023 13:05:57 +0000
Message-ID: <230114.patch.b2963e311a5b@nixpkgs.nixlore.dev>
In-Reply-To: <230114@nixpkgs.nixlore.dev>
References: <230114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230114/commits/b2963e311a5bafefed14b2d340a153da33c64ef4
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ligo/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/compilers/ligo/default.nix b/pkgs/development/compilers/ligo/default.nix
index 7493d73787a5..1ebcbe786850 100644
--- a/pkgs/development/compilers/ligo/default.nix
+++ b/pkgs/development/compilers/ligo/default.nix
@@ -10,6 +10,7 @@
 , mustache-go
 , yaml2json
 , tezos-rust-libs
+, darwin
 }:
 
 ocamlPackages.buildDunePackage rec {
@@ -110,6 +111,8 @@ ocamlPackages.buildDunePackage rec {
     pure-splitmix
     zarith_stubs_js
     simple-diff
+  ] ++ lib.optionals stdenv.isDarwin [
+    darwin.apple_sdk.frameworks.Security
   ];
 
   preBuild = ''
