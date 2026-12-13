From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/80] exportarr: allow local networking on darwin
Date: Sun, 13 Dec 2026 19:57:06 +0000
Message-ID: <601985.patch.8c6dc1d08489@nixpkgs.nixlore.dev>
In-Reply-To: <601985@nixpkgs.nixlore.dev>
References: <601985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601985/commits/8c6dc1d08489a8d903660abb32ad12bee353d45d
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exportarr/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ex/exportarr/package.nix b/pkgs/by-name/ex/exportarr/package.nix
index eff10e663409..9832363b79f2 100644
--- a/pkgs/by-name/ex/exportarr/package.nix
+++ b/pkgs/by-name/ex/exportarr/package.nix
@@ -29,6 +29,8 @@ buildGoModule (finalAttrs: {
 
   tags = lib.optionals stdenv.hostPlatform.isLinux [ "netgo" ];
 
+  __darwinAllowLocalNetworking = true;
+
   preCheck = ''
     # Run all tests.
     unset subPackages
