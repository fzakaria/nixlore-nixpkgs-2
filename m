From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/80] kubedock: allow local networking on darwin
Date: Sun, 13 Dec 2026 19:57:29 +0000
Message-ID: <601985.patch.1e15cc4fadae@nixpkgs.nixlore.dev>
In-Reply-To: <601985@nixpkgs.nixlore.dev>
References: <601985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601985/commits/1e15cc4fadae492b204f06f7fc8406da1a2852f4
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubedock/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ku/kubedock/package.nix b/pkgs/by-name/ku/kubedock/package.nix
index 82d0aef7fd5a..9a5c7acea9bf 100644
--- a/pkgs/by-name/ku/kubedock/package.nix
+++ b/pkgs/by-name/ku/kubedock/package.nix
@@ -26,6 +26,8 @@ buildGoModule (finalAttrs: {
 
   env.CGO_ENABLED = 0;
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Minimal implementation of the Docker API that will orchestrate containers on a Kubernetes cluster";
     homepage = "https://github.com/joyrex2001/kubedock";
