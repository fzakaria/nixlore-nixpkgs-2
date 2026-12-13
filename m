From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 47/80] mpls: allow local networking on darwin
Date: Sun, 13 Dec 2026 19:57:35 +0000
Message-ID: <601985.patch.3cafd4139104@nixpkgs.nixlore.dev>
In-Reply-To: <601985@nixpkgs.nixlore.dev>
References: <601985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601985/commits/3cafd4139104dd0b56566c52e6d8b9ef102b22b8
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpls/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/mp/mpls/package.nix b/pkgs/by-name/mp/mpls/package.nix
index 9003a7a09212..c928b7a74347 100644
--- a/pkgs/by-name/mp/mpls/package.nix
+++ b/pkgs/by-name/mp/mpls/package.nix
@@ -30,6 +30,8 @@ buildGoModule (finalAttrs: {
 
   passthru.updateScript = nix-update-script { };
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Live preview of markdown using Language Server Protocol";
     homepage = "https://github.com/mhersson/mpls";
