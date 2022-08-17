From: "a-kenji" <aks.kenji@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] fixup! add Security directly call in all-packages
Date: Wed, 17 Aug 2022 22:05:41 +0000
Message-ID: <187178.patch.709ce6483a36@nixpkgs.nixlore.dev>
In-Reply-To: <187178@nixpkgs.nixlore.dev>
References: <187178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187178/commits/709ce6483a363e5f07d291526bab7518a9f4b440
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/matrix-hebbot/default.nix | 5 ++---
 pkgs/top-level/all-packages.nix        | 4 +++-
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/matrix-hebbot/default.nix b/pkgs/servers/matrix-hebbot/default.nix
index 8c1eec15dc7f..6bc6dc8ff8c1 100644
--- a/pkgs/servers/matrix-hebbot/default.nix
+++ b/pkgs/servers/matrix-hebbot/default.nix
@@ -9,7 +9,7 @@
 , autoconf
 , automake
 , withSecurity ? true
-, darwin # darwin Security.framework
+, Security # darwin Security.framework
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -28,8 +28,7 @@ rustPlatform.buildRustPackage rec {
   nativeBuildInputs = [ pkg-config cmake ] ++
     lib.optionals (stdenv.isDarwin && !withSecurity) [ autoconf automake ];
 
-  buildInputs = [ openssl ] ++ lib.optional (stdenv.isDarwin && withSecurity) darwin.apple_sdk.frameworks.Security
-  ;
+  buildInputs = [ openssl ] ++ lib.optional (stdenv.isDarwin && withSecurity) Security;
 
   meta = with lib; {
     description = "A Matrix bot which can generate \"This Week in X\" like blog posts ";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0cd8a1d2d768..6fc839254760 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3986,7 +3986,9 @@ with pkgs;
 
   hebcal = callPackage ../tools/misc/hebcal {};
 
-  hebbot = callPackage ../servers/matrix-hebbot {};
+  hebbot = callPackage ../servers/matrix-hebbot {
+     inherit (darwin.apple_sdk.frameworks) Security;
+  };
 
   hexio = callPackage ../development/tools/hexio { };
 
