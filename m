From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] faraday: 0.2.5-alpha -> 0.2.11-alpha
Date: Thu, 25 May 2023 06:37:26 +0000
Message-ID: <233932.patch.3d858b4227d6@nixpkgs.nixlore.dev>
In-Reply-To: <233932@nixpkgs.nixlore.dev>
References: <233932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233932/commits/3d858b4227d65a7a7d556bf11149f27518af9c69
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/blockchains/faraday/default.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/blockchains/faraday/default.nix b/pkgs/applications/blockchains/faraday/default.nix
index 76e91f2bbe55..14b065329bb1 100644
--- a/pkgs/applications/blockchains/faraday/default.nix
+++ b/pkgs/applications/blockchains/faraday/default.nix
@@ -1,23 +1,31 @@
 { buildGoModule
 , fetchFromGitHub
 , lib
+, testers
+, faraday
 }:
 
 buildGoModule rec {
   pname = "faraday";
-  version = "0.2.5-alpha";
+  version = "0.2.11-alpha";
 
   src = fetchFromGitHub {
     owner = "lightninglabs";
     repo = "faraday";
     rev = "v${version}";
-    sha256 = "16mz333a6awii6g46gr597j31jmgws4285s693q0b87fl1ggj2zz";
+    hash = "sha256-KiGj24sBeClmzW60lRrvXwgXf3My7jhHTY+VhIMMp0k=";
   };
 
-  vendorSha256 = "1nclmvypxp5436q6qaagp1k5bfmaia7hsykw47va0pijlsvsbmck";
+  vendorHash = "sha256-ku/4VE1Gj62vuJLh9J6vKlxpyI7S0RsMDozV7U5YDe4=";
 
   subPackages = [ "cmd/frcli" "cmd/faraday" ];
 
+  ldflags = [ "-s" "-w" ];
+
+  passthru.tests.version = testers.testVersion {
+    package = faraday;
+  };
+
   meta = with lib; {
     description = "LND Channel Management Tools";
     homepage = "https://github.com/lightninglabs/faraday";
