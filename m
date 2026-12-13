From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 63/80] protorpc: allow local networking on darwin
Date: Sun, 13 Dec 2026 19:57:51 +0000
Message-ID: <601985.patch.9b98cdda802c@nixpkgs.nixlore.dev>
In-Reply-To: <601985@nixpkgs.nixlore.dev>
References: <601985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601985/commits/9b98cdda802c6e5c02beed2a6ca02eb9f8f03983
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/protorpc/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pr/protorpc/package.nix b/pkgs/by-name/pr/protorpc/package.nix
index 72764652d51f..76811f7bb2e9 100644
--- a/pkgs/by-name/pr/protorpc/package.nix
+++ b/pkgs/by-name/pr/protorpc/package.nix
@@ -22,6 +22,8 @@ buildGoModule (finalAttrs: {
     "-w"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Google Protocol Protobufs RPC for Go";
     homepage = "https://github.com/chai2010/protorpc";
