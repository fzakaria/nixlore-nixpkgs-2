From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/80] kubelogin-oidc: allow local networking on darwin
Date: Sun, 13 Dec 2026 19:57:30 +0000
Message-ID: <601985.patch.0da0e39615af@nixpkgs.nixlore.dev>
In-Reply-To: <601985@nixpkgs.nixlore.dev>
References: <601985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601985/commits/0da0e39615afb8649c3c409a9ff93eab3717ded9
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubelogin-oidc/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ku/kubelogin-oidc/package.nix b/pkgs/by-name/ku/kubelogin-oidc/package.nix
index bb382a7f3f56..abb1dd6d6f99 100644
--- a/pkgs/by-name/ku/kubelogin-oidc/package.nix
+++ b/pkgs/by-name/ku/kubelogin-oidc/package.nix
@@ -26,6 +26,8 @@ buildGoModule (finalAttrs: {
 
   vendorHash = "sha256-gXQ63DExnVwcQDaC3jZOHasmbkD8Vkb6w4hW7zQMU+Q=";
 
+  __darwinAllowLocalNetworking = true;
+
   # test all packages
   preCheck = ''
     unset subPackages
