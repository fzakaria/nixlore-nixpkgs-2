From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onefetch: fix build on darwin
Date: Thu, 17 Nov 2022 16:04:11 +0000
Message-ID: <201648.patch.66c7c0b178ee@nixpkgs.nixlore.dev>
In-Reply-To: <201648@nixpkgs.nixlore.dev>
References: <201648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201648/commits/66c7c0b178eeb65bc68f3008d4640515780cb67d
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/onefetch/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/onefetch/default.nix b/pkgs/tools/misc/onefetch/default.nix
index d4cc9f08f1ac..8311290feb84 100644
--- a/pkgs/tools/misc/onefetch/default.nix
+++ b/pkgs/tools/misc/onefetch/default.nix
@@ -2,6 +2,7 @@
 , rustPlatform
 , fetchFromGitHub
 , cmake
+, installShellFiles
 , pkg-config
 , zstd
 , stdenv
@@ -9,7 +10,6 @@
 , libresolv
 , Security
 , git
-, installShellFiles
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -41,6 +41,7 @@ rustPlatform.buildRustPackage rec {
 
   preCheck = ''
     git init
+    git config user.name nixbld
     git config user.email nixbld@example.com
     git add .
     git commit -m test
