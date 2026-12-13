From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/80] kubepug: allow local networking on darwin
Date: Sun, 13 Dec 2026 19:57:32 +0000
Message-ID: <601985.patch.9ec014fa23f5@nixpkgs.nixlore.dev>
In-Reply-To: <601985@nixpkgs.nixlore.dev>
References: <601985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601985/commits/9ec014fa23f5eab9da89ba7dbb1bcc14f6ee4f16
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubepug/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ku/kubepug/package.nix b/pkgs/by-name/ku/kubepug/package.nix
index 5cf3b9c965cb..a4a37b9e1aeb 100644
--- a/pkgs/by-name/ku/kubepug/package.nix
+++ b/pkgs/by-name/ku/kubepug/package.nix
@@ -23,6 +23,8 @@ buildGoModule (finalAttrs: {
     "-X sigs.k8s.io/release-utils/version.gitVersion=${finalAttrs.version}"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Checks a Kubernetes cluster for objects using deprecated API versions";
     homepage = "https://github.com/kubepug/kubepug";
