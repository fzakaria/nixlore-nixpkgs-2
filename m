From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/80] cloudflare-ddns: allow local networking on darwin
Date: Sun, 13 Dec 2026 19:56:58 +0000
Message-ID: <601985.patch.c5bdfa852e09@nixpkgs.nixlore.dev>
In-Reply-To: <601985@nixpkgs.nixlore.dev>
References: <601985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601985/commits/c5bdfa852e09378ed200506c40e130c65fd49e6c
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cloudflare-ddns/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/cl/cloudflare-ddns/package.nix b/pkgs/by-name/cl/cloudflare-ddns/package.nix
index aa68fe357d5b..6cf17a23805b 100644
--- a/pkgs/by-name/cl/cloudflare-ddns/package.nix
+++ b/pkgs/by-name/cl/cloudflare-ddns/package.nix
@@ -20,6 +20,8 @@ buildGoModule (finalAttrs: {
     "cmd/ddns"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Dynamic DNS (DDNS) client for Cloudflare";
     longDescription = ''
