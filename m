From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/80] google-cloud-bigtable-tool: allow local networking on darwin
Date: Sun, 13 Dec 2026 19:57:17 +0000
Message-ID: <601985.patch.307369838c30@nixpkgs.nixlore.dev>
In-Reply-To: <601985@nixpkgs.nixlore.dev>
References: <601985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601985/commits/307369838c300bdb20c28d3dd547166fc6bc1637
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/google-cloud-bigtable-tool/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/go/google-cloud-bigtable-tool/package.nix b/pkgs/by-name/go/google-cloud-bigtable-tool/package.nix
index 9bfe268cf6fc..f19e808b3622 100644
--- a/pkgs/by-name/go/google-cloud-bigtable-tool/package.nix
+++ b/pkgs/by-name/go/google-cloud-bigtable-tool/package.nix
@@ -17,6 +17,8 @@ buildGoModule (finalAttrs: {
 
   vendorHash = "sha256-kwvEfvHs6XF84bB3Ss1307OjId0nh/0Imih1fRFdY0M=";
 
+  __darwinAllowLocalNetworking = true;
+
   checkFlags = [
     "-short"
   ];
