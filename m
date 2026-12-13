From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 74/80] vegeta: allow local networking on darwin
Date: Sun, 13 Dec 2026 19:58:02 +0000
Message-ID: <601985.patch.0188f8f3f5f9@nixpkgs.nixlore.dev>
In-Reply-To: <601985@nixpkgs.nixlore.dev>
References: <601985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601985/commits/0188f8f3f5f9ecd674482b47fd1bb06c43077728
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vegeta/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ve/vegeta/package.nix b/pkgs/by-name/ve/vegeta/package.nix
index c91cad3af46e..b2221dd32e0b 100644
--- a/pkgs/by-name/ve/vegeta/package.nix
+++ b/pkgs/by-name/ve/vegeta/package.nix
@@ -32,6 +32,8 @@ buildGoModule rec {
       "-extldflags '-static'"
     ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Versatile HTTP load testing tool";
     longDescription = ''
