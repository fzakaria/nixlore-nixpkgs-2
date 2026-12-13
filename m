From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 53/80] pb: allow local networking on darwin
Date: Sun, 13 Dec 2026 19:57:41 +0000
Message-ID: <601985.patch.bbb9cde165d4@nixpkgs.nixlore.dev>
In-Reply-To: <601985@nixpkgs.nixlore.dev>
References: <601985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601985/commits/bbb9cde165d487365174d003e2124a6f9386848f
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pb/pb/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pb/pb/package.nix b/pkgs/by-name/pb/pb/package.nix
index 58f4176b5cb8..5d3f3809b0bb 100644
--- a/pkgs/by-name/pb/pb/package.nix
+++ b/pkgs/by-name/pb/pb/package.nix
@@ -26,6 +26,8 @@ buildGoModule (finalAttrs: {
 
   # Version test has been removed since it requires network access.
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     homepage = "https://github.com/parseablehq/pb";
     changelog = "https://github.com/parseablehq/pb/releases/tag/v${finalAttrs.version}";
