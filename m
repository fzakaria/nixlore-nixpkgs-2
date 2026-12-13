From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kitops: allow local networking on darwin
Date: Sun, 13 Dec 2026 05:15:14 +0000
Message-ID: <601693.patch.8aba1d6f768f@nixpkgs.nixlore.dev>
In-Reply-To: <601693@nixpkgs.nixlore.dev>
References: <601693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601693/commits/8aba1d6f768f52f61175d4e24616fb1bf2ca45d6
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kitops/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ki/kitops/package.nix b/pkgs/by-name/ki/kitops/package.nix
index 23999fef2e7c..21bcfa6247be 100644
--- a/pkgs/by-name/ki/kitops/package.nix
+++ b/pkgs/by-name/ki/kitops/package.nix
@@ -7,6 +7,10 @@
 
 buildGoModule (finalAttrs: {
   __structuredAttrs = true;
+
+  # The tests start local HTTP servers through httptest.
+  __darwinAllowLocalNetworking = true;
+
   pname = "kitops";
   version = "1.16.0";
 
