From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bump: enable tests
Date: Wed, 13 Apr 2022 15:15:45 +0000
Message-ID: <168501.patch.0e1781821755@nixpkgs.nixlore.dev>
In-Reply-To: <168501@nixpkgs.nixlore.dev>
References: <168501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168501/commits/0e178182175555db0e639c5de2ba40d0be547390
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/github/bump/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/github/bump/default.nix b/pkgs/development/tools/github/bump/default.nix
index cba623dec790..1ec060386e3b 100644
--- a/pkgs/development/tools/github/bump/default.nix
+++ b/pkgs/development/tools/github/bump/default.nix
@@ -13,12 +13,15 @@ buildGoModule rec {
 
   vendorSha256 = "sha256-ZeKokW6jMiKrXLfnxwEBF+wLuFQufnPUnA/EnuhvrwI=";
 
-  doCheck = false;
-
   ldflags = [
     "-X main.buildVersion=${version}" "-X main.buildCommit=${version}" "-X main.buildDate=1970-01-01"
   ];
 
+  preCheck = ''
+    # git_test.go:55: repository does not exist
+    substituteInPlace git_test.go --replace "Test_githubRepoDetect" "Skip_githubRepoDetect"
+  '';
+
   meta = with lib; {
     license = licenses.mit;
     homepage = "https://github.com/mroth/bump";
