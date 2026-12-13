From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 49/80] nvdtools: allow local networking on darwin
Date: Sun, 13 Dec 2026 19:57:37 +0000
Message-ID: <601985.patch.c16327f5ee54@nixpkgs.nixlore.dev>
In-Reply-To: <601985@nixpkgs.nixlore.dev>
References: <601985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601985/commits/c16327f5ee5478d251febb6b5e9a687c461b1cb9
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nv/nvdtools/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/nv/nvdtools/package.nix b/pkgs/by-name/nv/nvdtools/package.nix
index 7db368207b88..3ee82ecc7803 100644
--- a/pkgs/by-name/nv/nvdtools/package.nix
+++ b/pkgs/by-name/nv/nvdtools/package.nix
@@ -22,6 +22,8 @@ buildGoModule (finalAttrs: {
     "-w"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Tools to work with the feeds (vulnerabilities, CPE dictionary etc.) distributed by National Vulnerability Database";
     homepage = "https://github.com/facebookincubator/nvdtools";
