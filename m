From: "Ivan Kovnatsky" <ikovnatsky@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] aws-iam-authenticator: Add ldflags options and release version
Date: Mon, 11 Jan 2021 12:52:40 +0000
Message-ID: <109015.patch.7d1f55fbfdcf@nixpkgs.nixlore.dev>
In-Reply-To: <109015@nixpkgs.nixlore.dev>
References: <109015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109015/commits/7d1f55fbfdcfe32bc39f1328c98b76e9b796a626
X-GitHub-Login: ivankovnatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/aws-iam-authenticator/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/security/aws-iam-authenticator/default.nix b/pkgs/tools/security/aws-iam-authenticator/default.nix
index 00b3669afd8a..524c31126eb7 100644
--- a/pkgs/tools/security/aws-iam-authenticator/default.nix
+++ b/pkgs/tools/security/aws-iam-authenticator/default.nix
@@ -13,6 +13,8 @@ buildGoModule rec {
 
   vendorSha256 = null;
 
+  buildFlagsArray = [ "-ldflags=-s -w -X pkg.Version=v${version}" ];
+
   meta = with lib; {
     homepage = "https://github.com/kubernetes-sigs/aws-iam-authenticator";
     description = "AWS IAM credentials for Kubernetes authentication";
