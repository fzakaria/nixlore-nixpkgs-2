From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-rice: rename pname; enable tests
Date: Thu, 07 Apr 2022 12:51:47 +0000
Message-ID: <167702.patch.a0cd73aaba4a@nixpkgs.nixlore.dev>
In-Reply-To: <167702@nixpkgs.nixlore.dev>
References: <167702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167702/commits/a0cd73aaba4a7568a0566f280bbe949d6543c93d
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/go.rice/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/tools/misc/go.rice/default.nix b/pkgs/tools/misc/go.rice/default.nix
index f691221dd7be..771f3493157c 100644
--- a/pkgs/tools/misc/go.rice/default.nix
+++ b/pkgs/tools/misc/go.rice/default.nix
@@ -1,7 +1,7 @@
 { lib, buildGoModule, fetchFromGitHub }:
 
 buildGoModule rec {
-  pname = "go.rice";
+  pname = "go-rice";
   version = "1.0.2";
 
   src = fetchFromGitHub {
@@ -13,8 +13,6 @@ buildGoModule rec {
 
   vendorSha256 = "sha256-VlpdZcqg7yWUADN8oD/IAgAXVdzJeIeymx2Pu/7E21o=";
 
-  doCheck = false;
-
   subPackages = [ "." "rice" ];
 
   meta = with lib; {
@@ -24,4 +22,3 @@ buildGoModule rec {
     maintainers = with maintainers; [ blaggacao ];
   };
 }
-
