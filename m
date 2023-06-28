From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lightning-pool: 0.5.3-alpha -> 0.6.4-beta
Date: Wed, 28 Jun 2023 06:17:07 +0000
Message-ID: <240274.patch.6c4f65a205f4@nixpkgs.nixlore.dev>
In-Reply-To: <240274@nixpkgs.nixlore.dev>
References: <240274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240274/commits/6c4f65a205f49a0a6be14113dc2b011efbf0c8b7
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/blockchains/lightning-pool/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/blockchains/lightning-pool/default.nix b/pkgs/applications/blockchains/lightning-pool/default.nix
index ccb65fb0fd87..0846db643db8 100644
--- a/pkgs/applications/blockchains/lightning-pool/default.nix
+++ b/pkgs/applications/blockchains/lightning-pool/default.nix
@@ -5,19 +5,21 @@
 
 buildGoModule rec {
   pname = "lightning-pool";
-  version = "0.5.3-alpha";
+  version = "0.6.4-beta";
 
   src = fetchFromGitHub {
     owner = "lightninglabs";
     repo = "pool";
     rev = "v${version}";
-    sha256 = "1nc3hksk9qcxrsyqpz9vcfc8x093rc8yx8ppfk177j9fhdnn8bk7";
+    hash = "sha256-lSc/zOZ5VpmaZ7jrlGvSaczrgOtAMS9tDUxcMoFdBmQ=";
   };
 
-  vendorSha256 = "09yxaa74814l1rp0arqhqpplr2j0p8dj81zqcbxlwp5ckjv9r2za";
+  vendorHash = "sha256-DD27zUW524qe9yLaVPEzw/c4sSzlH89HMw0PdtNYEhg=";
 
   subPackages = [ "cmd/pool" "cmd/poold" ];
 
+  ldflags = [ "-s" "-w" ];
+
   meta = with lib; {
     description = "Lightning Pool Client";
     homepage = "https://github.com/lightninglabs/pool";
