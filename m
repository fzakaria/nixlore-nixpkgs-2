From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 55/80] pgweb: allow local networking on darwin
Date: Sun, 13 Dec 2026 19:57:43 +0000
Message-ID: <601985.patch.6d375a755ca6@nixpkgs.nixlore.dev>
In-Reply-To: <601985@nixpkgs.nixlore.dev>
References: <601985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601985/commits/6d375a755ca63943ffc2d89e07a3d28945c66e8a
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pg/pgweb/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pg/pgweb/package.nix b/pkgs/by-name/pg/pgweb/package.nix
index 272811167f70..0e347bcdc159 100644
--- a/pkgs/by-name/pg/pgweb/package.nix
+++ b/pkgs/by-name/pg/pgweb/package.nix
@@ -30,6 +30,8 @@ buildGoModule (finalAttrs: {
     "-w"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   checkFlags =
     let
       skippedTests = [
