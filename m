From: "Aaron Janse" <aaron@ajanse.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/22] add `meta` to rust-sysroot test
Date: Sat, 15 Aug 2020 23:28:04 +0000
Message-ID: <95542.patch.0ac33bf3f89c@nixpkgs.nixlore.dev>
In-Reply-To: <95542@nixpkgs.nixlore.dev>
References: <95542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95542/commits/0ac33bf3f89c843803bce45ebe5b5a8865b67948
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/test/rust-sysroot/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/test/rust-sysroot/default.nix b/pkgs/test/rust-sysroot/default.nix
index c6e9ecb89d9b..10b37278af9a 100644
--- a/pkgs/test/rust-sysroot/default.nix
+++ b/pkgs/test/rust-sysroot/default.nix
@@ -1,4 +1,4 @@
-{ rustPlatform, fetchFromGitHub, writeText }:
+{ lib, rustPlatform, fetchFromGitHub, writeText }:
 
 rustPlatform.buildRustPackage rec {
     name = "blog_os-sysroot-test";
@@ -38,4 +38,9 @@ rustPlatform.buildRustPackage rec {
 
     # Tests don't work for `no_std`. See https://os.phil-opp.com/testing/
     doCheck = false; 
+
+    meta = with lib; {
+        description = "Test for using custom sysroots with buildRustPackage.";
+        maintainers = with maintainers; [ aaronjanse ];
+    };
 }
