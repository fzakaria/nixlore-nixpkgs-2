From: =?utf-8?q?Moritz_B=C3=B6hme?= <mail@moritzboeh.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fsrx: add version test
Date: Thu, 09 Jun 2022 18:01:18 +0000
Message-ID: <177065.patch.291158d2294d@nixpkgs.nixlore.dev>
In-Reply-To: <177065@nixpkgs.nixlore.dev>
References: <177065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177065/commits/291158d2294dd7fb8071aa49cee2a58b8f12c32c
X-GitHub-Login: MoritzBoehme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/fsrx/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/fsrx/default.nix b/pkgs/tools/misc/fsrx/default.nix
index dd421a127c15..11267a8385b2 100644
--- a/pkgs/tools/misc/fsrx/default.nix
+++ b/pkgs/tools/misc/fsrx/default.nix
@@ -1,4 +1,4 @@
-{ lib, fetchFromGitHub, rustPlatform }:
+{ lib, fetchFromGitHub, rustPlatform, testers, fsrx }:
 
 rustPlatform.buildRustPackage rec {
   pname = "fsrx";
@@ -13,6 +13,10 @@ rustPlatform.buildRustPackage rec {
 
   cargoSha256 = "sha256-5h+ou9FLCG/WWMEQPsCTa1q+PovxUJs+6lzQ0L2bKIs=";
 
+  passthru.tests.version = testers.testVersion {
+      package = fsrx;
+  };
+
   meta = with lib; {
     description = "A flow state reader in the terminal";
     homepage = "https://github.com/coloradocolby/fsrx";
