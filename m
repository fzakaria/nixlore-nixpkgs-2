From: "Bryan A. S" <bryanasdev000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aws-iam-authenticator: fix ldflags
Date: Mon, 13 Jun 2022 16:54:11 +0000
Message-ID: <177544.patch.8722479fd456@nixpkgs.nixlore.dev>
In-Reply-To: <177544@nixpkgs.nixlore.dev>
References: <177544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177544/commits/8722479fd45611b9827850965653c49ddfdc79e8
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- changed ldflags to reflect https://github.com/kubernetes-sigs/aws-iam-authenticator/commit/4c82478b1f79ccff1ff31dcfbbf558045ba43dfb
---
 pkgs/tools/security/aws-iam-authenticator/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/security/aws-iam-authenticator/default.nix b/pkgs/tools/security/aws-iam-authenticator/default.nix
index 2d2c2630b9f9..8a7bb408f221 100644
--- a/pkgs/tools/security/aws-iam-authenticator/default.nix
+++ b/pkgs/tools/security/aws-iam-authenticator/default.nix
@@ -15,7 +15,12 @@ buildGoModule rec {
   deleteVendor = true;
   vendorSha256 = null;
 
-  ldflags = [ "-s" "-w" "-X main.version=v${version}" ];
+  ldflags = let PKG = "sigs.k8s.io/aws-iam-authenticator"; in [
+    "-s" "-w"
+    "-X ${PKG}/pkg.Version=${version}"
+    "-X ${PKG}/pkg.BuildDate=1970-01-01T01:01:01Z"
+    "-X ${PKG}/pkg.CommitID=${version}"
+  ];
 
   subPackages = [ "cmd/aws-iam-authenticator" ];
 
