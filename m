From: "Finn Behrens" <me@kloenk.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] skim: disable tests on aarch64-darwin
Date: Sun, 16 Jan 2022 14:08:14 +0000
Message-ID: <155220.patch.632b4089cc10@nixpkgs.nixlore.dev>
In-Reply-To: <155220@nixpkgs.nixlore.dev>
References: <155220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155220/commits/632b4089cc10df153fbafef56532006c0030a17e
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/skim/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/skim/default.nix b/pkgs/tools/misc/skim/default.nix
index 6319b1747949..e7a39709630e 100644
--- a/pkgs/tools/misc/skim/default.nix
+++ b/pkgs/tools/misc/skim/default.nix
@@ -33,7 +33,7 @@ rustPlatform.buildRustPackage rec {
   '';
 
   # https://github.com/lotabout/skim/issues/440
-  doCheck = !(stdenv.isDarwin && stdenv.isAarch64);
+  doCheck = !stdenv.isAarch64;
 
   meta = with lib; {
     description = "Command-line fuzzy finder written in Rust";
