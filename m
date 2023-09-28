From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] ssm-agent: add passthru.updateScript
Date: Thu, 28 Sep 2023 12:31:00 +0000
Message-ID: <257830.patch.62c2d2b52fea@nixpkgs.nixlore.dev>
In-Reply-To: <257830@nixpkgs.nixlore.dev>
References: <257830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257830/commits/62c2d2b52fea9b40b2b2cdb7ff56b5783ea45da0
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/ssm-agent/default.nix         | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/cluster/ssm-agent/default.nix b/pkgs/applications/networking/cluster/ssm-agent/default.nix
index ea017fa24b74..c27447d6631d 100644
--- a/pkgs/applications/networking/cluster/ssm-agent/default.nix
+++ b/pkgs/applications/networking/cluster/ssm-agent/default.nix
@@ -8,9 +8,10 @@
 , dmidecode
 , util-linux
 , bashInteractive
-, overrideEtc ? true
+, nix-update-script
 , testers
 , ssm-agent
+, overrideEtc ? true
 }:
 
 let
@@ -131,9 +132,12 @@ buildGoPackage rec {
     wrapProgram $out/bin/amazon-ssm-agent --prefix PATH : ${bashInteractive}/bin
   '';
 
-  passthru.tests.version = testers.testVersion {
-    package = ssm-agent;
-    command = "amazon-ssm-agent --version";
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.version = testers.testVersion {
+      package = ssm-agent;
+      command = "amazon-ssm-agent --version";
+    };
   };
 
   meta = with lib; {
