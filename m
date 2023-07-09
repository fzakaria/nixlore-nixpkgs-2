From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kube-score: add version test
Date: Sun, 09 Jul 2023 14:28:03 +0000
Message-ID: <242483.patch.a112a598a3cd@nixpkgs.nixlore.dev>
In-Reply-To: <242483@nixpkgs.nixlore.dev>
References: <242483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242483/commits/a112a598a3cd0dd65399486287201705c2ee16c0
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/kube-score/default.nix            | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/applications/networking/cluster/kube-score/default.nix b/pkgs/applications/networking/cluster/kube-score/default.nix
index 720bf00ff6b3..3caa17c2a5e2 100644
--- a/pkgs/applications/networking/cluster/kube-score/default.nix
+++ b/pkgs/applications/networking/cluster/kube-score/default.nix
@@ -1,6 +1,8 @@
 { lib
 , buildGoModule
 , fetchFromGitHub
+, testers
+, kube-score
 }:
 
 buildGoModule rec {
@@ -23,6 +25,13 @@ buildGoModule rec {
     "-X=main.commit=${src.rev}"
   ];
 
+  passthru.tests = {
+    version = testers.testVersion {
+      package = kube-score;
+      command = "kube-score version";
+    };
+  };
+
   meta = with lib; {
     description = "Kubernetes object analysis with recommendations for improved reliability and security";
     homepage = "https://github.com/zegl/kube-score";
