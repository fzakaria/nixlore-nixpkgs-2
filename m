From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 64/80] restic-rest-server: allow local networking on darwin
Date: Sun, 13 Dec 2026 19:57:52 +0000
Message-ID: <601985.patch.9f435cdcec65@nixpkgs.nixlore.dev>
In-Reply-To: <601985@nixpkgs.nixlore.dev>
References: <601985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601985/commits/9f435cdcec65973ff4245344a91545caf4c6fbed
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/restic-rest-server/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/re/restic-rest-server/package.nix b/pkgs/by-name/re/restic-rest-server/package.nix
index 2930683587c3..ec433e800bec 100644
--- a/pkgs/by-name/re/restic-rest-server/package.nix
+++ b/pkgs/by-name/re/restic-rest-server/package.nix
@@ -20,6 +20,8 @@ buildGoModule (finalAttrs: {
 
   passthru.tests.restic = nixosTests.restic-rest-server;
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     changelog = "https://github.com/restic/rest-server/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     description = "High performance HTTP server that implements restic's REST backend API";
