From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/80] git-codereview: allow local networking on darwin
Date: Sun, 13 Dec 2026 19:57:12 +0000
Message-ID: <601985.patch.50779839e3e5@nixpkgs.nixlore.dev>
In-Reply-To: <601985@nixpkgs.nixlore.dev>
References: <601985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601985/commits/50779839e3e5ab01efbdb31b9ae55627738605b8
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-codereview/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gi/git-codereview/package.nix b/pkgs/by-name/gi/git-codereview/package.nix
index 8f8b0018762e..9c893004d12b 100644
--- a/pkgs/by-name/gi/git-codereview/package.nix
+++ b/pkgs/by-name/gi/git-codereview/package.nix
@@ -23,6 +23,8 @@ buildGoModule (finalAttrs: {
     "-w"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   nativeCheckInputs = [ git ];
 
   meta = {
