From: "pcasaretto" <pcasaretto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] get ldflags right
Date: Tue, 13 Sep 2022 19:31:06 +0000
Message-ID: <191106.patch.a2182fc7a93e@nixpkgs.nixlore.dev>
In-Reply-To: <191106@nixpkgs.nixlore.dev>
References: <191106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191106/commits/a2182fc7a93e1bfabbbece5ea319ca2b561a6d65
X-GitHub-Login: pcasaretto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/numary/default.nix | 28 +++++++++++++++++++++-------
 1 file changed, 21 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/misc/numary/default.nix b/pkgs/tools/misc/numary/default.nix
index 789f96edacfe..90cb461d0e69 100644
--- a/pkgs/tools/misc/numary/default.nix
+++ b/pkgs/tools/misc/numary/default.nix
@@ -1,4 +1,4 @@
-{ buildGoModule, fetchFromGitHub, lib, numary, testers }:
+{ buildGoModule, fetchFromGitHub, lib }:
 
 buildGoModule rec {
   pname = "numary";
@@ -8,17 +8,31 @@ buildGoModule rec {
     owner = "numary";
     repo = "ledger";
     rev = "v${version}";
-    hash = "sha256-fNV5a70Kno+6TozjcGRygxdJmrFepe+s8wIbbzO5q4k=";
+    hash = "sha256-wMfdCCycVXv6Lg1OVzyNXCDk39OdD9mZvbirPtRQols=";
+    # populate values that require us to use git. By doing this in postFetch we
+    # can delete .git afterwards and maintain better reproducibility of the src.
+    leaveDotGit = true;
+    postFetch = ''
+      date -u -d "@$(git -C $out log -1 --pretty=%ct)" "+%Y-%m-%d %H:%M UTC" > $out/DATE
+      git -C $out rev-parse HEAD > $out/COMMIT
+      rm -rf $out/.git
+    '';
   };
 
   vendorSha256 = "sha256-P4/wq2Sn6xEcIzYUFf6Vus1wrBBGKumTYFRoCEfkvrQ=";
 
-  passthru.tests.version = testers.testVersion {
-    package = numary;
-    command = "numary version";
-  };
+  ldflags = ["-X github.com/numary/ledger/cmd.Version=${version}"];
+
+  # ldflags based on metadata from git and source
+  preBuild = ''
+    ldflags+=" -X github.com/numary/ledger/cmd.Commit=$(cat COMMIT)"
+    ldflags+=" -X 'github.com/numary/ledger/cmd.BuildDate=$(cat DATE)'"
+  '';
+
+  tags = ["json1" "netgo"];
 
-  checkPhase = "";
+  # tests depend on docker runtime
+  doCheck = false;
 
   meta = with lib; {
     description = "A programmable financial ledger to build money-moving apps";
