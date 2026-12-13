From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/80] broadcast-box: allow local networking on darwin
Date: Sun, 13 Dec 2026 19:56:53 +0000
Message-ID: <601985.patch.c819f4634a75@nixpkgs.nixlore.dev>
In-Reply-To: <601985@nixpkgs.nixlore.dev>
References: <601985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601985/commits/c819f4634a75e79f6f886d01b0e7a3b9d4cfa993
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/broadcast-box/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/br/broadcast-box/package.nix b/pkgs/by-name/br/broadcast-box/package.nix
index 79d9026584de..67a598aceee8 100644
--- a/pkgs/by-name/br/broadcast-box/package.nix
+++ b/pkgs/by-name/br/broadcast-box/package.nix
@@ -61,6 +61,8 @@ buildGoModule (finalAttrs: {
     inherit (nixosTests) broadcast-box;
   };
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "WebRTC broadcast server";
     homepage = "https://github.com/Glimesh/broadcast-box";
