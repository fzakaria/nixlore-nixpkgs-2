From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 62/80] protoc-gen-connect-go: allow local networking on darwin
Date: Sun, 13 Dec 2026 19:57:50 +0000
Message-ID: <601985.patch.57fe42b40e08@nixpkgs.nixlore.dev>
In-Reply-To: <601985@nixpkgs.nixlore.dev>
References: <601985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601985/commits/57fe42b40e0834f030376ee4b5c9de548416f033
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/protoc-gen-connect-go/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pr/protoc-gen-connect-go/package.nix b/pkgs/by-name/pr/protoc-gen-connect-go/package.nix
index 5c5d16d3a7be..7970e664c3d2 100644
--- a/pkgs/by-name/pr/protoc-gen-connect-go/package.nix
+++ b/pkgs/by-name/pr/protoc-gen-connect-go/package.nix
@@ -21,6 +21,8 @@ buildGoModule (finalAttrs: {
     "cmd/protoc-gen-connect-go"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   preCheck = ''
     # test all paths
     unset subPackages
