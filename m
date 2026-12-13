From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/80] dcrwallet: allow local networking on darwin
Date: Sun, 13 Dec 2026 19:57:00 +0000
Message-ID: <601985.patch.398587d4b7b1@nixpkgs.nixlore.dev>
In-Reply-To: <601985@nixpkgs.nixlore.dev>
References: <601985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601985/commits/398587d4b7b1e5a2c5e02b8fcfd87ff29603858f
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dc/dcrwallet/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/dc/dcrwallet/package.nix b/pkgs/by-name/dc/dcrwallet/package.nix
index 1dc2df28979b..66e231a6a76f 100644
--- a/pkgs/by-name/dc/dcrwallet/package.nix
+++ b/pkgs/by-name/dc/dcrwallet/package.nix
@@ -19,6 +19,8 @@ buildGoModule (finalAttrs: {
 
   subPackages = [ "." ];
 
+  __darwinAllowLocalNetworking = true;
+
   checkFlags = [
     # Test fails with:
     # 'x509_test.go:201: server did not report bad certificate error;
