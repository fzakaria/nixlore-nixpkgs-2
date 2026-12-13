From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] free5gc-udr: pass go test -skip as a single flag
Date: Sun, 13 Dec 2026 04:53:58 +0000
Message-ID: <601680.patch.e2f38dac291d@nixpkgs.nixlore.dev>
In-Reply-To: <601680@nixpkgs.nixlore.dev>
References: <601680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601680/commits/e2f38dac291dbcba966c562b7e34c4b252833477
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/free5gc-udr/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fr/free5gc-udr/package.nix b/pkgs/by-name/fr/free5gc-udr/package.nix
index e35f22238805..d6846105f5cc 100644
--- a/pkgs/by-name/fr/free5gc-udr/package.nix
+++ b/pkgs/by-name/fr/free5gc-udr/package.nix
@@ -33,7 +33,7 @@ buildGoModule (finalAttrs: {
   versionCheckProgramArg = "irrelevant"; # has no version flag, empty string didn't work
 
   checkFlags = [
-    "-skip TestUDR_InfluData_CreateThenGet"
+    "-skip=TestUDR_InfluData_CreateThenGet"
     # --- FAIL: TestUDR_InfluData_CreateThenGet (30.00s)
     #     Error Trace:    /build/source/internal/sbi/api_sanity_test.go:64
     #     Error:          Expected nil, but got: topology.ServerSelectionError
