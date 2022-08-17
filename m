From: "a-kenji" <aks.kenji@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] fixup! add darwin security framework
Date: Wed, 17 Aug 2022 22:05:40 +0000
Message-ID: <187178.patch.4719d333200a@nixpkgs.nixlore.dev>
In-Reply-To: <187178@nixpkgs.nixlore.dev>
References: <187178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187178/commits/4719d333200a366147882f4d727bc5be882c7f0d
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/matrix-hebbot/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/matrix-hebbot/default.nix b/pkgs/servers/matrix-hebbot/default.nix
index 376ea1efdbaf..8c1eec15dc7f 100644
--- a/pkgs/servers/matrix-hebbot/default.nix
+++ b/pkgs/servers/matrix-hebbot/default.nix
@@ -1,10 +1,15 @@
 { lib
 , fetchFromGitHub
 , pkgs
+, stdenv
 , rustPlatform
 , pkg-config
 , cmake
 , openssl
+, autoconf
+, automake
+, withSecurity ? true
+, darwin # darwin Security.framework
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -20,9 +25,11 @@ rustPlatform.buildRustPackage rec {
 
   cargoSha256 = "sha256-ZNETA2JUZCS8/a2oeF+JCGVKbzeyhp51D0BmBTPToOw=";
 
-  nativeBuildInputs = [ pkg-config cmake ];
+  nativeBuildInputs = [ pkg-config cmake ] ++
+    lib.optionals (stdenv.isDarwin && !withSecurity) [ autoconf automake ];
 
-  buildInputs = [ openssl ];
+  buildInputs = [ openssl ] ++ lib.optional (stdenv.isDarwin && withSecurity) darwin.apple_sdk.frameworks.Security
+  ;
 
   meta = with lib; {
     description = "A Matrix bot which can generate \"This Week in X\" like blog posts ";
