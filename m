From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/15] lychee: allow local networking on darwin
Date: Sun, 13 Dec 2026 20:07:08 +0000
Message-ID: <601988.patch.c6c0bf333914@nixpkgs.nixlore.dev>
In-Reply-To: <601988@nixpkgs.nixlore.dev>
References: <601988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601988/commits/c6c0bf33391443f7a5a01fa4c991e2253c5c1226
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ly/lychee/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ly/lychee/package.nix b/pkgs/by-name/ly/lychee/package.nix
index 2726432bacb5..c987d12b27d1 100644
--- a/pkgs/by-name/ly/lychee/package.nix
+++ b/pkgs/by-name/ly/lychee/package.nix
@@ -40,6 +40,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     installShellFiles
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   nativeCheckInputs = [ cacert ];
 
   postFixup = lib.optionalString canRun ''
