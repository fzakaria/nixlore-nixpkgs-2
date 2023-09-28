From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] ssm-agent: add passthru.tests.version
Date: Thu, 28 Sep 2023 12:30:57 +0000
Message-ID: <257830.patch.bf08e5603218@nixpkgs.nixlore.dev>
In-Reply-To: <257830@nixpkgs.nixlore.dev>
References: <257830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257830/commits/bf08e5603218b7cf94113068824a3f95bc24d340
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/ssm-agent/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/networking/cluster/ssm-agent/default.nix b/pkgs/applications/networking/cluster/ssm-agent/default.nix
index 08996bf84d40..888693d82ab6 100644
--- a/pkgs/applications/networking/cluster/ssm-agent/default.nix
+++ b/pkgs/applications/networking/cluster/ssm-agent/default.nix
@@ -9,6 +9,8 @@
 , util-linux
 , bashInteractive
 , overrideEtc ? true
+, testers
+, ssm-agent
 }:
 
 let
@@ -129,6 +131,11 @@ buildGoPackage rec {
     wrapProgram $out/bin/amazon-ssm-agent --prefix PATH : ${bashInteractive}/bin
   '';
 
+  passthru.tests.version = testers.testVersion {
+    package = ssm-agent;
+    command = "amazon-ssm-agent --version";
+  };
+
   meta = with lib; {
     description = "Agent to enable remote management of your Amazon EC2 instance configuration";
     homepage = "https://github.com/aws/amazon-ssm-agent";
