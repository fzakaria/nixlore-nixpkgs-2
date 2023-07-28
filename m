From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] karma: 0.114 -> 0.115
Date: Fri, 28 Jul 2023 20:55:57 +0000
Message-ID: <245953.patch.e75a8ae64834@nixpkgs.nixlore.dev>
In-Reply-To: <245953@nixpkgs.nixlore.dev>
References: <245953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245953/commits/e75a8ae64834b45486c5b1e322b4b178ffc85f97
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/prymitive/karma/compare/v0.114...v0.115

Changelog: https://github.com/prymitive/karma/blob/v0.115/CHANGELOG.md
---
 pkgs/servers/monitoring/karma/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/monitoring/karma/default.nix b/pkgs/servers/monitoring/karma/default.nix
index e176a692780d..5bc19740d8de 100644
--- a/pkgs/servers/monitoring/karma/default.nix
+++ b/pkgs/servers/monitoring/karma/default.nix
@@ -10,20 +10,20 @@
 
 buildGoModule rec {
   pname = "karma";
-  version = "0.114";
+  version = "0.115";
 
   src = fetchFromGitHub {
     owner = "prymitive";
     repo = "karma";
     rev = "v${version}";
-    hash = "sha256-ZstBumK2ywwdr1ksMN7P8mHdYUiMOpfpYnvt0v0Io4w=";
+    hash = "sha256-SW/nmJcSk/LmoKLuD5stsSaRGaJctl6hVSODNCT9i64=";
   };
 
-  vendorHash = "sha256-ZsXPA4KyKbc/bwkidyHNDg62mE8KlE+yIssOBZLmHVg=";
+  vendorHash = "sha256-Y55AaB8KRV+Tq/Trg1BOOwziyt+yJ2b3iVYA6bDebQY=";
 
   npmDeps = fetchNpmDeps {
     src = "${src}/ui";
-    hash = "sha256-gxsq+wwD+fUACkC07DWeVkvVtipZkEcPIR5RcPsPato=";
+    hash = "sha256-/L+eU0xwaopL2im9epiZiZ23dUqJ+3OwhWw/rIZC6hI=";
   };
 
   npmRoot = "ui";
@@ -60,6 +60,7 @@ buildGoModule rec {
   passthru.tests.karma = nixosTests.karma;
 
   meta = with lib; {
+    changelog = "https://github.com/prymitive/karma/blob/${src.rev}/CHANGELOG.md";
     description = "Alert dashboard for Prometheus Alertmanager";
     homepage = "https://karma-dashboard.io/";
     license = licenses.asl20;
