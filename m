From: "Daniel Beckwith" <djbsnx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Fix lib ref
Date: Fri, 25 Mar 2022 00:57:49 +0000
Message-ID: <165718.patch.67c59cba8ffc@nixpkgs.nixlore.dev>
In-Reply-To: <165718@nixpkgs.nixlore.dev>
References: <165718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165718/commits/67c59cba8ffc9b68f177843ecdd623762bbe2e05
X-GitHub-Login: dbeckwith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/bootimage/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/rust/bootimage/default.nix b/pkgs/development/tools/rust/bootimage/default.nix
index 1014b5f03e08..9da7aeaa8cc3 100644
--- a/pkgs/development/tools/rust/bootimage/default.nix
+++ b/pkgs/development/tools/rust/bootimage/default.nix
@@ -17,7 +17,7 @@ rustPlatform.buildRustPackage rec {
 
   cargoSha256 = "03jximwqgjq7359c5mxbyfja2d04y57h34f87aby8jy0lz99jy2x";
 
-  meta = with stdenv.lib; {
+  meta = with lib; {
     description = "Creates a bootable disk image from a Rust OS kernel.";
     homepage = "https://github.com/rust-osdev/bootimage";
     license = with licenses; [ asl20 mit ];
