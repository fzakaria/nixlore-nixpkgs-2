From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 70/80] tgpt: allow local networking on darwin
Date: Sun, 13 Dec 2026 19:57:58 +0000
Message-ID: <601985.patch.3a9c48404268@nixpkgs.nixlore.dev>
In-Reply-To: <601985@nixpkgs.nixlore.dev>
References: <601985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601985/commits/3a9c48404268a8822d6fc56953e10cfe22cd8c83
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tg/tgpt/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/tg/tgpt/package.nix b/pkgs/by-name/tg/tgpt/package.nix
index 70b06a8b5cdb..2dc5fc7e8b9f 100644
--- a/pkgs/by-name/tg/tgpt/package.nix
+++ b/pkgs/by-name/tg/tgpt/package.nix
@@ -22,6 +22,8 @@ buildGoModule (finalAttrs: {
 
   ldflags = [ "-s" ];
 
+  __darwinAllowLocalNetworking = true;
+
   checkFlags =
     let
       skippedTests = [
