From: =?utf-8?q?Felix_Schr=C3=B6ter?= <dev@felschr.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] {nickel,nls}: fix darwin build
Date: Wed, 12 Jul 2023 01:23:19 +0000
Message-ID: <242966.patch.2a710a92dc53@nixpkgs.nixlore.dev>
In-Reply-To: <242966@nixpkgs.nixlore.dev>
References: <242966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242966/commits/2a710a92dc530bc321980bcd99d082c7b7ee86d4
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/nickel/default.nix        | 9 +++++++++
 pkgs/development/tools/language-servers/nls/default.nix | 2 +-
 2 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/nickel/default.nix b/pkgs/development/interpreters/nickel/default.nix
index d74bfbc4f380..aedda430ea37 100644
--- a/pkgs/development/interpreters/nickel/default.nix
+++ b/pkgs/development/interpreters/nickel/default.nix
@@ -1,7 +1,10 @@
 { lib
+, stdenv
 , rustPlatform
 , fetchFromGitHub
 , python3
+, libiconv
+, darwin
 , nix-update-script
 }:
 
@@ -22,6 +25,12 @@ rustPlatform.buildRustPackage rec {
 
   nativeBuildInputs = [
     python3
+  ] ++ lib.optionals stdenv.isDarwin [
+    libiconv
+  ];
+
+  buildInputs = [ ] ++ lib.optionals stdenv.isDarwin [
+    darwin.apple_sdk.frameworks.Security
   ];
 
   passthru.updateScript = nix-update-script { };
diff --git a/pkgs/development/tools/language-servers/nls/default.nix b/pkgs/development/tools/language-servers/nls/default.nix
index 9b9fea87b30e..34cd681eb5fe 100644
--- a/pkgs/development/tools/language-servers/nls/default.nix
+++ b/pkgs/development/tools/language-servers/nls/default.nix
@@ -6,7 +6,7 @@
 rustPlatform.buildRustPackage {
   pname = "nls";
 
-  inherit (nickel) src version nativeBuildInputs;
+  inherit (nickel) src version nativeBuildInputs buildInputs;
 
   cargoHash = "sha256-UGfc5cr6vl10aCVihOEEZktF8MzT56C9/wSvSQhCiVs=";
 
