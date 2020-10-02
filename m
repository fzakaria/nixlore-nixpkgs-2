From: "Matthias Devlamynck" <matthias.devlamynck@mailoo.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] effitask: fix build
Date: Fri, 02 Oct 2020 06:45:30 +0000
Message-ID: <99362.patch.ed6a21f97053@nixpkgs.nixlore.dev>
In-Reply-To: <99362@nixpkgs.nixlore.dev>
References: <99362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99362/commits/ed6a21f97053c2453e84aee34e0e893b4970ad97
X-GitHub-Login: mdevlamynck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ab0e7bffa099277b64d0732079bd79e83a458271)
---
 pkgs/applications/misc/effitask/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/effitask/default.nix b/pkgs/applications/misc/effitask/default.nix
index f8adc7f61f6c..4f3255551c21 100644
--- a/pkgs/applications/misc/effitask/default.nix
+++ b/pkgs/applications/misc/effitask/default.nix
@@ -4,6 +4,7 @@
 , pkg-config
 , openssl
 , gtk3
+, rust
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -29,7 +30,7 @@ rustPlatform.buildRustPackage rec {
   # default installPhase don't install assets
   installPhase = ''
     runHook preInstall
-    make install PREFIX="$out"
+    make install PREFIX="$out" TARGET="target/${rust.toRustTarget stdenv.hostPlatform}/release/effitask"
     runHook postInstall
   '';
 
