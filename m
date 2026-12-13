From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/80] grpc-gateway: allow local networking on darwin
Date: Sun, 13 Dec 2026 19:57:19 +0000
Message-ID: <601985.patch.fe8314976ef7@nixpkgs.nixlore.dev>
In-Reply-To: <601985@nixpkgs.nixlore.dev>
References: <601985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601985/commits/fe8314976ef7f194affb591105a3ad5d02f27a9f
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grpc-gateway/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gr/grpc-gateway/package.nix b/pkgs/by-name/gr/grpc-gateway/package.nix
index 90a81283e5a6..3324fdd182f8 100644
--- a/pkgs/by-name/gr/grpc-gateway/package.nix
+++ b/pkgs/by-name/gr/grpc-gateway/package.nix
@@ -38,6 +38,8 @@ buildGoModule (finalAttrs: {
     };
   };
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "GRPC to JSON proxy generator plugin for Google Protocol Buffers";
     longDescription = ''
