From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 45/80] lifecycled: allow local networking on darwin
Date: Sun, 13 Dec 2026 19:57:33 +0000
Message-ID: <601985.patch.9b1a93acbd8d@nixpkgs.nixlore.dev>
In-Reply-To: <601985@nixpkgs.nixlore.dev>
References: <601985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601985/commits/9b1a93acbd8d03edcc5d10b87d4d3d1ddc6071eb
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lifecycled/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/lifecycled/package.nix b/pkgs/by-name/li/lifecycled/package.nix
index 8c8d3587e2ce..c4e4d95322b5 100644
--- a/pkgs/by-name/li/lifecycled/package.nix
+++ b/pkgs/by-name/li/lifecycled/package.nix
@@ -22,6 +22,8 @@ buildGoModule (finalAttrs: {
       --replace /usr/bin/lifecycled $out/bin/lifecycled
   '';
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Daemon for responding to AWS AutoScaling Lifecycle Hooks";
     homepage = "https://github.com/buildkite/lifecycled/";
