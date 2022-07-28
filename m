From: "Ross Light" <ross@zombiezen.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Use `with lib;`
Date: Thu, 28 Jul 2022 22:50:57 +0000
Message-ID: <183514.patch.46eb4c4e3a77@nixpkgs.nixlore.dev>
In-Reply-To: <183514@nixpkgs.nixlore.dev>
References: <183514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183514/commits/46eb4c4e3a7735793981445cc4c0783447507600
X-GitHub-Login: zombiezen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/ghz/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/networking/ghz/default.nix b/pkgs/tools/networking/ghz/default.nix
index eef7c1025bf1..3276cbe82562 100644
--- a/pkgs/tools/networking/ghz/default.nix
+++ b/pkgs/tools/networking/ghz/default.nix
@@ -10,18 +10,18 @@ buildGoModule rec {
     rev = "v${version}";
     sha256 = "sha256-5l2PeN+VxTaORAkmAfI9TCGd4W6y8BFs/eY4T9nYJuc=";
   };
-  
+
   proxyVendor = true;
   vendorSha256 = "sha256-R1OB4jTmyyS2O91vqSNjmSA19KutHzPLcLQ7R7tCsIA=";
 
   subPackages = ["cmd/ghz" "cmd/ghz-web"];
 
-ldflags = [ "-s" "-w" ];
+  ldflags = [ "-s" "-w" ];
 
-  meta = {
+  meta = with lib; {
     description = "Simple gRPC benchmarking and load testing tool";
     homepage = "https://ghz.sh";
-    license = lib.licenses.asl20;
-    maintainers = [ lib.maintainers.zombiezen ];
+    license = licenses.asl20;
+    maintainers = [ maintainers.zombiezen ];
   };
 }
