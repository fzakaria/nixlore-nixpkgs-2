From: "Ross Light" <ross@zombiezen.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Add ldflags
Date: Thu, 28 Jul 2022 22:50:56 +0000
Message-ID: <183514.patch.eeec043db450@nixpkgs.nixlore.dev>
In-Reply-To: <183514@nixpkgs.nixlore.dev>
References: <183514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183514/commits/eeec043db4502f980c28091f0295b1d7a59f3ae7
X-GitHub-Login: zombiezen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Azat Bahawi <azat+github@bahawi.net>
---
 pkgs/tools/networking/ghz/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/networking/ghz/default.nix b/pkgs/tools/networking/ghz/default.nix
index 509182ff81de..eef7c1025bf1 100644
--- a/pkgs/tools/networking/ghz/default.nix
+++ b/pkgs/tools/networking/ghz/default.nix
@@ -10,11 +10,14 @@ buildGoModule rec {
     rev = "v${version}";
     sha256 = "sha256-5l2PeN+VxTaORAkmAfI9TCGd4W6y8BFs/eY4T9nYJuc=";
   };
+  
   proxyVendor = true;
   vendorSha256 = "sha256-R1OB4jTmyyS2O91vqSNjmSA19KutHzPLcLQ7R7tCsIA=";
 
   subPackages = ["cmd/ghz" "cmd/ghz-web"];
 
+ldflags = [ "-s" "-w" ];
+
   meta = {
     description = "Simple gRPC benchmarking and load testing tool";
     homepage = "https://ghz.sh";
